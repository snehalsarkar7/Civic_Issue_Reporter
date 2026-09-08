import 'report_status.dart';

/// Represents a historical status change event for a civic report.
class StatusUpdate {
  final ReportStatus status;
  final String note;
  final DateTime timestamp;

  const StatusUpdate({
    required this.status,
    required this.note,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() {
    return {
      'status': status.name,
      'note': note,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory StatusUpdate.fromJson(Map<String, dynamic> json) {
    return StatusUpdate(
      status: ReportStatus.fromString(json['status'] as String? ?? 'submitted'),
      note: json['note'] as String? ?? '',
      timestamp: json['timestamp'] != null
          ? DateTime.tryParse(json['timestamp'] as String) ?? DateTime.now()
          : DateTime.now(),
    );
  }
}
