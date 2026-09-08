import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/report_status.dart';
import 'reports_controller.dart';

/// Aggregated statistics model for dashboard & profile.
class CivicStats {
  final int total;
  final int resolved;
  final int inProgress;
  final int pending;
  final int underReview;

  const CivicStats({
    this.total = 0,
    this.resolved = 0,
    this.inProgress = 0,
    this.pending = 0,
    this.underReview = 0,
  });
}

/// Computes statistics reactively from the reports stream.
final civicStatsProvider = Provider<CivicStats>((ref) {
  final allReportsAsync = ref.watch(allReportsStreamProvider);

  return allReportsAsync.maybeWhen(
    data: (reports) {
      int total = reports.length;
      int resolved = reports.where((r) => r.status == ReportStatus.resolved).length;
      int inProgress = reports.where((r) => r.status == ReportStatus.inProgress).length;
      int pending = reports.where((r) => r.status == ReportStatus.submitted).length;
      int underReview = reports.where((r) => r.status == ReportStatus.underReview).length;

      return CivicStats(
        total: total,
        resolved: resolved,
        inProgress: inProgress,
        pending: pending,
        underReview: underReview,
      );
    },
    orElse: () => const CivicStats(),
  );
});
