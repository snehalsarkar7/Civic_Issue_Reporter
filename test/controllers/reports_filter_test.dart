import 'package:civic_issue_reporter/domain/entities/civic_category.dart';
import 'package:civic_issue_reporter/domain/entities/civic_report.dart';
import 'package:civic_issue_reporter/domain/entities/report_status.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Reports Filtering & Sorting Logic Tests', () {
    late List<CivicReport> sampleReports;

    setUp(() {
      final now = DateTime.now();
      sampleReports = [
        CivicReport(
          id: 'CIV-2026-001',
          category: CivicCategory.pothole,
          title: 'Deep pothole on Main Street',
          description: 'Pothole near crossroad.',
          imagePaths: [],
          latitude: 26.9,
          longitude: 75.8,
          address: 'Main Street, Jaipur',
          status: ReportStatus.submitted,
          createdAt: now.subtract(const Duration(days: 2)),
          updatedAt: now.subtract(const Duration(days: 2)),
          statusHistory: [],
        ),
        CivicReport(
          id: 'CIV-2026-002',
          category: CivicCategory.brokenStreetlight,
          title: 'Dark streetlight in Park',
          description: 'Non working light.',
          imagePaths: [],
          latitude: 26.85,
          longitude: 75.82,
          address: 'Park Avenue, Jaipur',
          status: ReportStatus.inProgress,
          createdAt: now.subtract(const Duration(days: 1)),
          updatedAt: now.subtract(const Duration(days: 1)),
          statusHistory: [],
        ),
        CivicReport(
          id: 'CIV-2026-003',
          category: CivicCategory.waterLeakage,
          title: 'Pipe burst in Sector 5',
          description: 'Severe water leakage.',
          imagePaths: [],
          latitude: 26.91,
          longitude: 75.79,
          address: 'Sector 5, Jaipur',
          status: ReportStatus.resolved,
          createdAt: now,
          updatedAt: now,
          statusHistory: [],
        ),
      ];
    });

    test('Filter by search query matches title, category, and address', () {
      final query = 'streetlight';
      final results = sampleReports.where((r) {
        return r.id.toLowerCase().contains(query) ||
            r.title.toLowerCase().contains(query) ||
            r.category.name.toLowerCase().contains(query) ||
            r.address.toLowerCase().contains(query);
      }).toList();

      expect(results.length, 1);
      expect(results.first.id, 'CIV-2026-002');
    });

    test('Filter by status correctly isolates specific statuses', () {
      final resolved = sampleReports.where((r) => r.status == ReportStatus.resolved).toList();
      expect(resolved.length, 1);
      expect(resolved.first.id, 'CIV-2026-003');

      final submitted = sampleReports.where((r) => r.status == ReportStatus.submitted).toList();
      expect(submitted.length, 1);
      expect(submitted.first.id, 'CIV-2026-001');
    });

    test('Sort by newest first places recent reports on top', () {
      final sorted = List<CivicReport>.from(sampleReports)
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

      expect(sorted.first.id, 'CIV-2026-003');
      expect(sorted.last.id, 'CIV-2026-001');
    });
  });
}
