import 'civic_category.dart';
import 'report_status.dart';
import 'status_update.dart';

/// Domain entity representing a Civic Report.
class CivicReport {
  final String id;
  final CivicCategory category;
  final String title;
  final String description;
  final String? additionalNotes;
  final List<String> imagePaths;
  final double latitude;
  final double longitude;
  final String address;
  final ReportStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<StatusUpdate> statusHistory;
  final String? reporterId;
  final String? reporterName;
  final String? reporterEmail;

  const CivicReport({
    required this.id,
    required this.category,
    required this.title,
    required this.description,
    this.additionalNotes,
    required this.imagePaths,
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.statusHistory,
    this.reporterId,
    this.reporterName,
    this.reporterEmail,
  });

  /// Check if the report has any attached photos
  bool get hasImages => imagePaths.isNotEmpty;

  /// Primary image thumbnail (first image)
  String? get primaryImagePath => imagePaths.isNotEmpty ? imagePaths.first : null;

  CivicReport copyWith({
    String? id,
    CivicCategory? category,
    String? title,
    String? description,
    String? additionalNotes,
    List<String>? imagePaths,
    double? latitude,
    double? longitude,
    String? address,
    ReportStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<StatusUpdate>? statusHistory,
    String? reporterId,
    String? reporterName,
    String? reporterEmail,
  }) {
    return CivicReport(
      id: id ?? this.id,
      category: category ?? this.category,
      title: title ?? this.title,
      description: description ?? this.description,
      additionalNotes: additionalNotes ?? this.additionalNotes,
      imagePaths: imagePaths ?? this.imagePaths,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      address: address ?? this.address,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      statusHistory: statusHistory ?? this.statusHistory,
      reporterId: reporterId ?? this.reporterId,
      reporterName: reporterName ?? this.reporterName,
      reporterEmail: reporterEmail ?? this.reporterEmail,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'category': category.name,
      'title': title,
      'description': description,
      'additionalNotes': additionalNotes,
      'imagePaths': imagePaths,
      'latitude': latitude,
      'longitude': longitude,
      'address': address,
      'status': status.name,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'statusHistory': statusHistory.map((x) => x.toJson()).toList(),
      if (reporterId != null) 'reporterId': reporterId,
      if (reporterName != null) 'reporterName': reporterName,
      if (reporterEmail != null) 'reporterEmail': reporterEmail,
    };
  }

  factory CivicReport.fromMap(Map<String, dynamic> map) {
    return CivicReport(
      id: map['id'] as String? ?? '',
      category: CivicCategory.fromString(map['category'] as String? ?? 'other'),
      title: map['title'] as String? ?? '',
      description: map['description'] as String? ?? '',
      additionalNotes: map['additionalNotes'] as String?,
      imagePaths: (map['imagePaths'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      latitude: (map['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (map['longitude'] as num?)?.toDouble() ?? 0.0,
      address: map['address'] as String? ?? 'Unknown location',
      status: ReportStatus.fromString(map['status'] as String? ?? 'submitted'),
      createdAt: map['createdAt'] != null
          ? DateTime.tryParse(map['createdAt'] as String) ?? DateTime.now()
          : DateTime.now(),
      updatedAt: map['updatedAt'] != null
          ? DateTime.tryParse(map['updatedAt'] as String) ?? DateTime.now()
          : DateTime.now(),
      statusHistory: (map['statusHistory'] as List<dynamic>?)
              ?.map((x) => StatusUpdate.fromJson(Map<String, dynamic>.from(x as Map)))
              .toList() ??
          [],
      reporterId: map['reporterId'] as String?,
      reporterName: map['reporterName'] as String?,
      reporterEmail: map['reporterEmail'] as String?,
    );
  }
}
