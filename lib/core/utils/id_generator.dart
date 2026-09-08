/// Utility to generate civic report identifiers in the format: CIV-YYYY-XXXXXX
class IdGenerator {
  IdGenerator._();

  static int _sequence = 100000;

  /// Generates a standardized ID: e.g. CIV-2026-100001
  static String generateReportId({DateTime? date}) {
    final year = (date ?? DateTime.now()).year;
    _sequence++;
    if (_sequence > 999999) {
      _sequence = 100000;
    }
    return 'CIV-$year-${_sequence.toString().padLeft(6, '0')}';
  }
}
