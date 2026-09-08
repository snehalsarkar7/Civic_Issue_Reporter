import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/date_formatter.dart';
import '../../domain/entities/report_status.dart';
import '../../domain/entities/status_update.dart';

/// Visual timeline widget showing report progress across lifecycle stages.
class StatusTimelineWidget extends StatelessWidget {
  final ReportStatus currentStatus;
  final List<StatusUpdate> history;

  const StatusTimelineWidget({
    super.key,
    required this.currentStatus,
    required this.history,
  });

  static const List<ReportStatus> _lifecycleStages = [
    ReportStatus.submitted,
    ReportStatus.underReview,
    ReportStatus.assigned,
    ReportStatus.inProgress,
    ReportStatus.resolved,
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    if (currentStatus == ReportStatus.rejected) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.errorContainer,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.error.withValues(alpha: 0.3)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                color: AppColors.error,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.close, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Report Rejected',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.onErrorContainer,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    ReportStatus.rejected.description,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.onErrorContainer.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    final currentStageIndex = currentStatus.stepIndex;

    return Column(
      children: List.generate(_lifecycleStages.length, (index) {
        final stage = _lifecycleStages[index];
        final isPassed = index < currentStageIndex;
        final isCurrent = index == currentStageIndex;
        final isFuture = index > currentStageIndex;
        final isLast = index == _lifecycleStages.length - 1;

        // Find status update entry in history if available
        StatusUpdate? updateEntry;
        try {
          updateEntry = history.firstWhere((h) => h.status == stage);
        } catch (_) {
          updateEntry = null;
        }

        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Column: Dot and Connecting Line
              Column(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isPassed
                          ? AppColors.success
                          : isCurrent
                              ? stage.color
                              : (isDark ? AppColors.darkSurfaceVariant : AppColors.lightSurfaceVariant),
                      border: Border.all(
                        color: isPassed
                            ? AppColors.success
                            : isCurrent
                                ? stage.color
                                : (isDark ? AppColors.darkCardBorder : AppColors.lightCardBorder),
                        width: 2,
                      ),
                      boxShadow: isCurrent
                          ? [
                              BoxShadow(
                                color: stage.color.withValues(alpha: 0.35),
                                blurRadius: 8,
                                spreadRadius: 1,
                              ),
                            ]
                          : null,
                    ),
                    child: Center(
                      child: isPassed
                          ? const Icon(Icons.check, size: 16, color: Colors.white)
                          : isCurrent
                              ? Icon(stage.icon, size: 14, color: Colors.white)
                              : Container(
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: isDark ? AppColors.darkTextMuted : AppColors.lightTextMuted,
                                  ),
                                ),
                    ),
                  ),
                  if (!isLast)
                    Expanded(
                      child: Container(
                        width: 2,
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        color: isPassed
                            ? AppColors.success
                            : (isDark ? AppColors.darkCardBorder : AppColors.lightCardBorder),
                      ),
                    ),
                ],
              ),

              const SizedBox(width: 14),

              // Right Column: Title, Description, and Timestamp
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(bottom: isLast ? 0 : 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            stage.label,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: isCurrent ? FontWeight.w800 : FontWeight.w600,
                              color: isFuture
                                  ? (isDark ? AppColors.darkTextMuted : AppColors.lightTextMuted)
                                  : theme.colorScheme.onSurface,
                            ),
                          ),
                          if (updateEntry != null)
                            Text(
                              DateFormatter.formatRelative(updateEntry.timestamp),
                              style: TextStyle(
                                fontSize: 11,
                                color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(
                        updateEntry != null && updateEntry.note.isNotEmpty
                            ? updateEntry.note
                            : stage.description,
                        style: TextStyle(
                          fontSize: 12,
                          height: 1.35,
                          color: isFuture
                              ? (isDark ? AppColors.darkTextMuted.withValues(alpha: 0.6) : AppColors.lightTextMuted)
                              : theme.colorScheme.onSurface.withValues(alpha: 0.75),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
