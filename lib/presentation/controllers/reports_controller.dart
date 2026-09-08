import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/seed/seed_data_service.dart';
import '../../domain/entities/civic_category.dart';
import '../../domain/entities/civic_report.dart';
import '../../domain/entities/report_status.dart';
import '../../domain/entities/status_update.dart';
import '../../domain/repositories/report_repository.dart';
import 'providers.dart';

/// Sort options for reports list
enum ReportSortOption {
  newestFirst('Newest First'),
  oldestFirst('Oldest First'),
  byStatus('By Status');

  final String label;
  const ReportSortOption(this.label);
}

/// Filter and search state
class ReportFilterState {
  final String searchQuery;
  final ReportStatus? statusFilter;
  final CivicCategory? categoryFilter;
  final ReportSortOption sortOption;

  const ReportFilterState({
    this.searchQuery = '',
    this.statusFilter,
    this.categoryFilter,
    this.sortOption = ReportSortOption.newestFirst,
  });

  ReportFilterState copyWith({
    String? searchQuery,
    ReportStatus? Function()? statusFilter,
    CivicCategory? Function()? categoryFilter,
    ReportSortOption? sortOption,
  }) {
    return ReportFilterState(
      searchQuery: searchQuery ?? this.searchQuery,
      statusFilter: statusFilter != null ? statusFilter() : this.statusFilter,
      categoryFilter: categoryFilter != null ? categoryFilter() : this.categoryFilter,
      sortOption: sortOption ?? this.sortOption,
    );
  }
}

/// Filter state provider
final reportFilterProvider =
    StateNotifierProvider<ReportFilterController, ReportFilterState>((ref) {
  return ReportFilterController();
});

class ReportFilterController extends StateNotifier<ReportFilterState> {
  ReportFilterController() : super(const ReportFilterState());

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void setStatusFilter(ReportStatus? status) {
    state = state.copyWith(statusFilter: () => status);
  }

  void setCategoryFilter(CivicCategory? category) {
    state = state.copyWith(categoryFilter: () => category);
  }

  void setSortOption(ReportSortOption sortOption) {
    state = state.copyWith(sortOption: sortOption);
  }

  void resetFilters() {
    state = const ReportFilterState();
  }
}

/// Stream provider for all reports in repository
final allReportsStreamProvider = StreamProvider<List<CivicReport>>((ref) {
  final repository = ref.watch(reportRepositoryProvider);
  return repository.watchReports();
});

/// Filtered, searched and sorted reports provider
final filteredReportsProvider = Provider<List<CivicReport>>((ref) {
  final allReportsAsync = ref.watch(allReportsStreamProvider);
  final filter = ref.watch(reportFilterProvider);

  return allReportsAsync.maybeWhen(
    data: (reports) {
      var result = List<CivicReport>.from(reports);

      // Search Query Filter
      if (filter.searchQuery.trim().isNotEmpty) {
        final q = filter.searchQuery.toLowerCase().trim();
        result = result.where((r) {
          return r.id.toLowerCase().contains(q) ||
              r.title.toLowerCase().contains(q) ||
              r.description.toLowerCase().contains(q) ||
              r.category.name.toLowerCase().contains(q) ||
              r.address.toLowerCase().contains(q);
        }).toList();
      }

      // Status Filter
      if (filter.statusFilter != null) {
        result = result.where((r) => r.status == filter.statusFilter).toList();
      }

      // Category Filter
      if (filter.categoryFilter != null) {
        result = result.where((r) => r.category == filter.categoryFilter).toList();
      }

      // Sorting
      switch (filter.sortOption) {
        case ReportSortOption.newestFirst:
          result.sort((a, b) => b.createdAt.compareTo(a.createdAt));
          break;
        case ReportSortOption.oldestFirst:
          result.sort((a, b) => a.createdAt.compareTo(b.createdAt));
          break;
        case ReportSortOption.byStatus:
          result.sort((a, b) => a.status.index.compareTo(b.status.index));
          break;
      }

      return result;
    },
    orElse: () => [],
  );
});

/// Controller for report actions (status update, delete, reset)
final reportsControllerProvider = Provider<ReportsController>((ref) {
  final repository = ref.watch(reportRepositoryProvider);
  final seedService = ref.watch(seedDataServiceProvider);
  return ReportsController(repository, seedService);
});

class ReportsController {
  final ReportRepository _repository;
  final SeedDataService _seedService;

  ReportsController(this._repository, this._seedService);

  Future<void> deleteReport(String id) async {
    await _repository.deleteReport(id);
  }

  Future<void> updateReportStatus(String id, ReportStatus newStatus, String note) async {
    final existing = await _repository.getReportById(id);
    if (existing == null) return;

    final updatedHistory = List<StatusUpdate>.from(existing.statusHistory)
      ..add(
        StatusUpdate(
          status: newStatus,
          note: note.isNotEmpty ? note : 'Status updated to ${newStatus.label}',
          timestamp: DateTime.now(),
        ),
      );

    final updated = existing.copyWith(
      status: newStatus,
      updatedAt: DateTime.now(),
      statusHistory: updatedHistory,
    );

    await _repository.updateReport(updated);
  }

  Future<void> seedSampleReports() async {
    await _seedService.seedSampleReports();
  }

  Future<void> clearAllReports() async {
    await _repository.clearAllReports();
  }
}
