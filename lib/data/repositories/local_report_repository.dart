import 'dart:async';
import 'package:hive_flutter/hive_flutter.dart';
import '../../domain/entities/civic_report.dart';
import '../../domain/repositories/report_repository.dart';
import '../../services/storage/storage_service.dart';

/// Local implementation of ReportRepository using Hive NoSQL database.
/// Provides offline-first report persistence and reactive stream updates.
class LocalReportRepository implements ReportRepository {
  static const String boxName = 'civic_reports_box';

  final Box<Map> _box;
  final StorageService _storageService;
  final StreamController<List<CivicReport>> _reportsStreamController =
      StreamController<List<CivicReport>>.broadcast();

  LocalReportRepository({
    required Box<Map> box,
    required StorageService storageService,
  })  : _box = box,
        _storageService = storageService;

  static Future<LocalReportRepository> init({StorageService? storageService}) async {
    await Hive.initFlutter();
    final box = await Hive.openBox<Map>(boxName);
    return LocalReportRepository(
      box: box,
      storageService: storageService ?? StorageService(),
    );
  }

  @override
  Future<List<CivicReport>> getReports() async {
    final list = <CivicReport>[];
    for (final raw in _box.values) {
      try {
        final map = Map<String, dynamic>.from(raw);
        list.add(CivicReport.fromMap(map));
      } catch (_) {
        // Skip malformed entries
      }
    }
    // Sort descending by creation date (newest first)
    list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return list;
  }

  @override
  Future<CivicReport?> getReportById(String id) async {
    final raw = _box.get(id);
    if (raw == null) return null;
    try {
      final map = Map<String, dynamic>.from(raw);
      return CivicReport.fromMap(map);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> createReport(CivicReport report) async {
    await _box.put(report.id, report.toMap());
    _notifySubscribers();
  }

  @override
  Future<void> updateReport(CivicReport report) async {
    await _box.put(report.id, report.toMap());
    _notifySubscribers();
  }

  @override
  Future<void> deleteReport(String id) async {
    await _box.delete(id);
    await _storageService.deleteReportStorage(id);
    _notifySubscribers();
  }

  @override
  Future<void> clearAllReports() async {
    await _box.clear();
    await _storageService.clearAllStorage();
    _notifySubscribers();
  }

  @override
  Stream<List<CivicReport>> watchReports() async* {
    yield await getReports();
    yield* _reportsStreamController.stream;
  }

  void _notifySubscribers() async {
    final reports = await getReports();
    _reportsStreamController.add(reports);
  }

  void dispose() {
    _reportsStreamController.close();
  }
}
