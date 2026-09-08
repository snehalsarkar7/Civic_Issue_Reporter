import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// Supported lifecycle statuses for a civic report.
enum ReportStatus {
  submitted,
  underReview,
  assigned,
  inProgress,
  resolved,
  rejected;

  /// Human-readable label
  String get label {
    switch (this) {
      case ReportStatus.submitted:
        return 'Submitted';
      case ReportStatus.underReview:
        return 'Under Review';
      case ReportStatus.assigned:
        return 'Assigned';
      case ReportStatus.inProgress:
        return 'In Progress';
      case ReportStatus.resolved:
        return 'Resolved';
      case ReportStatus.rejected:
        return 'Rejected';
    }
  }

  /// Detailed description of the status
  String get description {
    switch (this) {
      case ReportStatus.submitted:
        return 'Report has been received and queued for initial verification.';
      case ReportStatus.underReview:
        return 'Municipal officers are reviewing and validating the report details.';
      case ReportStatus.assigned:
        return 'Field department and maintenance team have been assigned.';
      case ReportStatus.inProgress:
        return 'Work is actively in progress at the reported site.';
      case ReportStatus.resolved:
        return 'Issue has been fixed and verified by the civic team.';
      case ReportStatus.rejected:
        return 'Report was marked invalid, duplicate, or out of civic jurisdiction.';
    }
  }

  /// Status badge & text color
  Color get color {
    switch (this) {
      case ReportStatus.submitted:
        return AppColors.pending;
      case ReportStatus.underReview:
        return AppColors.underReview;
      case ReportStatus.assigned:
        return AppColors.info;
      case ReportStatus.inProgress:
        return AppColors.accent;
      case ReportStatus.resolved:
        return AppColors.success;
      case ReportStatus.rejected:
        return AppColors.error;
    }
  }

  /// Container background tint color
  Color get containerColor {
    switch (this) {
      case ReportStatus.submitted:
        return AppColors.pendingContainer;
      case ReportStatus.underReview:
        return AppColors.underReviewContainer;
      case ReportStatus.assigned:
        return AppColors.infoContainer;
      case ReportStatus.inProgress:
        return AppColors.warningContainer;
      case ReportStatus.resolved:
        return AppColors.successContainer;
      case ReportStatus.rejected:
        return AppColors.errorContainer;
    }
  }

  /// Status Icon
  IconData get icon {
    switch (this) {
      case ReportStatus.submitted:
        return Icons.send_rounded;
      case ReportStatus.underReview:
        return Icons.search_rounded;
      case ReportStatus.assigned:
        return Icons.assignment_ind_rounded;
      case ReportStatus.inProgress:
        return Icons.construction_rounded;
      case ReportStatus.resolved:
        return Icons.check_circle_rounded;
      case ReportStatus.rejected:
        return Icons.cancel_rounded;
    }
  }

  /// Progress step index for visual timeline (0 to 4)
  int get stepIndex {
    switch (this) {
      case ReportStatus.submitted:
        return 0;
      case ReportStatus.underReview:
        return 1;
      case ReportStatus.assigned:
        return 2;
      case ReportStatus.inProgress:
        return 3;
      case ReportStatus.resolved:
        return 4;
      case ReportStatus.rejected:
        return -1;
    }
  }

  /// Parse from string safely
  static ReportStatus fromString(String value) {
    return ReportStatus.values.firstWhere(
      (e) => e.name.toLowerCase() == value.toLowerCase() || e.label.toLowerCase() == value.toLowerCase(),
      orElse: () => ReportStatus.submitted,
    );
  }
}
