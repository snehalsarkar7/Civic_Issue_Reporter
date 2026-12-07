import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../../domain/entities/civic_report.dart';
import '../../domain/repositories/report_repository.dart';
import '../../services/firebase/firebase_bootstrap.dart';
import 'local_report_repository.dart';

/// Offline-first repository backed by Hive and synchronized with Cloud Firestore
/// whenever Firebase is initialized.
class HybridReportRepository implements ReportRepository {
  static const String collectionName = 'reports';

  final LocalReportRepository _local;
  final FirebaseFirestore? _firestore;

  HybridReportRepository({
    required LocalReportRepository local,
    FirebaseFirestore? firestore,
  })  : _local = local,
        _firestore = firestore ??
            (FirebaseBootstrap.isInitialized ? FirebaseFirestore.instance : null);

  bool get isCloudEnabled => _firestore != null;

  CollectionReference<Map<String, dynamic>>? get _collection =>
      _firestore?.collection(collectionName);

  @override
  Future<List<CivicReport>> getReports() async {
    final collection = _collection;
    if (collection != null) {
      try {
        final snapshot =
            await collection.orderBy('createdAt', descending: true).get();
        final remoteReports = <CivicReport>[];
        for (final doc in snapshot.docs) {
          final data = Map<String, dynamic>.from(doc.data());
          data['id'] ??= doc.id;
          final report = CivicReport.fromMap(data);
          remoteReports.add(report);
          await _local.updateReport(report);
        }
        if (remoteReports.isNotEmpty) {
          return remoteReports;
        }
      } catch (e) {
        debugPrint('Firestore getReports fallback to local Hive: $e');
      }
    }
    return _local.getReports();
  }

  @override
  Future<CivicReport?> getReportById(String id) async {
    final collection = _collection;
    if (collection != null) {
      try {
        final doc = await collection.doc(id).get();
        if (doc.exists && doc.data() != null) {
          final data = Map<String, dynamic>.from(doc.data()!);
          data['id'] ??= doc.id;
          final report = CivicReport.fromMap(data);
          await _local.updateReport(report);
          return report;
        }
      } catch (e) {
        debugPrint('Firestore getReportById fallback to local Hive: $e');
      }
    }
    return _local.getReportById(id);
  }

  @override
  Future<void> createReport(CivicReport report) async {
    await _local.createReport(report);
    final collection = _collection;
    if (collection != null) {
      try {
        await collection.doc(report.id).set(report.toMap());
      } catch (e) {
        debugPrint('Firestore createReport queued locally (sync failed): $e');
      }
    }
  }

  @override
  Future<void> updateReport(CivicReport report) async {
    await _local.updateReport(report);
    final collection = _collection;
    if (collection != null) {
      try {
        await collection.doc(report.id).set(report.toMap(), SetOptions(merge: true));
      } catch (e) {
        debugPrint('Firestore updateReport failed: $e');
      }
    }
  }

  @override
  Future<void> deleteReport(String id) async {
    await _local.deleteReport(id);
    final collection = _collection;
    if (collection != null) {
      try {
        await collection.doc(id).delete();
      } catch (e) {
        debugPrint('Firestore deleteReport failed: $e');
      }
    }
  }

  @override
  Future<void> clearAllReports() async {
    await _local.clearAllReports();
  }

  @override
  Stream<List<CivicReport>> watchReports() {
    final collection = _collection;
    if (collection == null) {
      return _local.watchReports();
    }

    late final StreamController<List<CivicReport>> controller;
    StreamSubscription<List<CivicReport>>? localSub;
    StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? remoteSub;

    controller = StreamController<List<CivicReport>>.broadcast(
      onListen: () {
        localSub = _local.watchReports().listen((localReports) {
          if (!controller.isClosed) {
            controller.add(localReports);
          }
        });

        remoteSub = collection
            .orderBy('createdAt', descending: true)
            .snapshots()
            .listen(
          (snapshot) async {
            final reports = <CivicReport>[];
            for (final doc in snapshot.docs) {
              final data = Map<String, dynamic>.from(doc.data());
              data['id'] ??= doc.id;
              final report = CivicReport.fromMap(data);
              reports.add(report);
              await _local.updateReport(report);
            }
            if (!controller.isClosed && reports.isNotEmpty) {
              controller.add(reports);
            }
          },
          onError: (Object e) {
            debugPrint('Firestore watchReports error (using local Hive): $e');
          },
        );
      },
      onCancel: () {
        localSub?.cancel();
        remoteSub?.cancel();
      },
    );

    return controller.stream;
  }
}
