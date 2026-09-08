import 'package:civic_issue_reporter/core/utils/id_generator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('IdGenerator Tests', () {
    test('generateReportId matches CIV-YYYY-XXXXXX pattern', () {
      final id = IdGenerator.generateReportId(date: DateTime(2026, 9, 8));

      expect(id.startsWith('CIV-2026-'), true);
      final parts = id.split('-');
      expect(parts.length, 3);
      expect(parts[0], 'CIV');
      expect(parts[1], '2026');
      expect(parts[2].length, 6);
      expect(int.tryParse(parts[2]), isNotNull);
    });

    test('generateReportId produces unique IDs across multiple calls', () {
      final ids = <String>{};
      for (int i = 0; i < 100; i++) {
        ids.add(IdGenerator.generateReportId());
      }
      expect(ids.length, 100);
    });
  });
}
