import '../entities/civic_report.dart';

/// Abstract contract for Civic Report data operations.
/// Enables seamless substitution of local database with Firebase / REST API in the future.
abstract class ReportRepository {
  /// Fetches all stored reports
  Future<List<CivicReport>> getReports();

  /// Fetches a single report by its unique ID
  Future<CivicReport?> getReportById(String id);

  /// Saves a new report
  Future<void> createReport(CivicReport report);

  /// Updates an existing report
  Future<void> updateReport(CivicReport report);

  /// Deletes a report and associated local image files
  Future<void> deleteReport(String id);

  /// Clears all stored reports
  Future<void> clearAllReports();

  /// Stream of reports for reactive UI updates
  Stream<List<CivicReport>> watchReports();
}
