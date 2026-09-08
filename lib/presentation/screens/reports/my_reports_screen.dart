import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../domain/entities/report_status.dart';
import '../../controllers/reports_controller.dart';
import '../../widgets/empty_state_view.dart';
import '../../widgets/report_card.dart';
import '../create_report/create_report_screen.dart';
import '../report_detail/report_detail_screen.dart';

/// My Reports Screen with search, status filtering, and sorting.
class MyReportsScreen extends ConsumerStatefulWidget {
  const MyReportsScreen({super.key});

  @override
  ConsumerState<MyReportsScreen> createState() => _MyReportsScreenState();
}

class _MyReportsScreenState extends ConsumerState<MyReportsScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredReports = ref.watch(filteredReportsProvider);
    final filterState = ref.watch(reportFilterProvider);
    final filterController = ref.read(reportFilterProvider.notifier);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Civic Reports'),
        actions: [
          // Sort Menu
          PopupMenuButton<ReportSortOption>(
            icon: const Icon(Icons.sort_rounded),
            tooltip: 'Sort Reports',
            initialValue: filterState.sortOption,
            onSelected: (option) => filterController.setSortOption(option),
            itemBuilder: (context) {
              return ReportSortOption.values.map((opt) {
                return PopupMenuItem(
                  value: opt,
                  child: Row(
                    children: [
                      if (filterState.sortOption == opt)
                        const Icon(Icons.check, size: 16, color: AppColors.primaryLight)
                      else
                        const SizedBox(width: 16),
                      const SizedBox(width: 8),
                      Text(opt.label),
                    ],
                  ),
                );
              }).toList();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search by ID, title, keyword or area...',
                prefixIcon: const Icon(Icons.search_rounded, size: 20),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, size: 18),
                        onPressed: () {
                          _searchController.clear();
                          filterController.setSearchQuery('');
                        },
                      )
                    : null,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
              onChanged: (val) => filterController.setSearchQuery(val),
            ),
          ),

          // Horizontal Status Filter Chips
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                // "All" chip
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: const Text('All'),
                    selected: filterState.statusFilter == null,
                    onSelected: (_) => filterController.setStatusFilter(null),
                  ),
                ),
                // Specific Status chips
                ...ReportStatus.values.map((status) {
                  final isSelected = filterState.statusFilter == status;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      avatar: Icon(
                        status.icon,
                        size: 14,
                        color: isSelected ? Colors.white : status.color,
                      ),
                      label: Text(status.label),
                      selected: isSelected,
                      selectedColor: status.color,
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : theme.colorScheme.onSurface,
                        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                        fontSize: 12,
                      ),
                      onSelected: (selected) {
                        filterController.setStatusFilter(selected ? status : null);
                      },
                    ),
                  );
                }),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // Reports List or Empty State
          Expanded(
            child: filteredReports.isEmpty
                ? EmptyStateView(
                    icon: Icons.assignment_late_outlined,
                    title: filterState.searchQuery.isNotEmpty || filterState.statusFilter != null
                        ? 'No Matching Reports'
                        : 'No Civic Reports Yet',
                    message: filterState.searchQuery.isNotEmpty || filterState.statusFilter != null
                        ? 'Try modifying your search keywords or clearing active filters.'
                        : 'You have not reported any civic issues yet. Help improve your city by submitting your first report!',
                    buttonText: filterState.searchQuery.isNotEmpty || filterState.statusFilter != null
                        ? 'Clear Filters'
                        : 'Report Your First Issue',
                    onButtonPressed: () {
                      if (filterState.searchQuery.isNotEmpty || filterState.statusFilter != null) {
                        _searchController.clear();
                        filterController.resetFilters();
                      } else {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const CreateReportScreen(),
                          ),
                        );
                      }
                    },
                  )
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    itemCount: filteredReports.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final report = filteredReports[index];
                      return ReportCard(
                        report: report,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => ReportDetailScreen(reportId: report.id),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
