import 'package:civic_issue_reporter/domain/entities/civic_category.dart';
import 'package:civic_issue_reporter/domain/entities/civic_report.dart';
import 'package:civic_issue_reporter/domain/entities/report_status.dart';
import 'package:civic_issue_reporter/domain/entities/status_update.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CivicReport and Model Tests', () {
    test('CivicReport serialize toMap and deserialize fromMap correctly', () {
      final now = DateTime.now();
      final report = CivicReport(
        id: 'CIV-2026-004281',
        category: CivicCategory.pothole,
        title: 'Deep pothole on main road',
        description: 'Dangerous pothole near the bus stop causing hazards.',
        additionalNotes: 'Near pole 12',
        imagePaths: ['/data/app/photos/photo_001.jpg'],
        latitude: 26.9124,
        longitude: 75.7873,
        address: 'Tonk Road, Jaipur, Rajasthan',
        status: ReportStatus.submitted,
        createdAt: now,
        updatedAt: now,
        statusHistory: [
          StatusUpdate(
            status: ReportStatus.submitted,
            note: 'Report created',
            timestamp: now,
          ),
        ],
      );

      final map = report.toMap();
      expect(map['id'], 'CIV-2026-004281');
      expect(map['category'], 'Pothole');
      expect(map['status'], 'submitted');
      expect(map['imagePaths'], ['/data/app/photos/photo_001.jpg']);

      final reconstituted = CivicReport.fromMap(map);
      expect(reconstituted.id, report.id);
      expect(reconstituted.category, CivicCategory.pothole);
      expect(reconstituted.title, report.title);
      expect(reconstituted.description, report.description);
      expect(reconstituted.imagePaths.length, 1);
      expect(reconstituted.hasImages, true);
      expect(reconstituted.primaryImagePath, '/data/app/photos/photo_001.jpg');
      expect(reconstituted.statusHistory.length, 1);
      expect(reconstituted.statusHistory.first.status, ReportStatus.submitted);
    });

    test('ReportStatus fromString parser handles various casing and fallback', () {
      expect(ReportStatus.fromString('submitted'), ReportStatus.submitted);
      expect(ReportStatus.fromString('Under Review'), ReportStatus.underReview);
      expect(ReportStatus.fromString('underReview'), ReportStatus.underReview);
      expect(ReportStatus.fromString('inProgress'), ReportStatus.inProgress);
      expect(ReportStatus.fromString('resolved'), ReportStatus.resolved);
      expect(ReportStatus.fromString('invalid_status'), ReportStatus.submitted);
    });

    test('CivicCategory fromString parser handles various names and fallback', () {
      expect(CivicCategory.fromString('pothole'), CivicCategory.pothole);
      expect(CivicCategory.fromString('brokenStreetlight'), CivicCategory.brokenStreetlight);
      expect(CivicCategory.fromString('garbageDump'), CivicCategory.garbageDump);
      expect(CivicCategory.fromString('unknown_category'), CivicCategory.other);
    });
  });
}
