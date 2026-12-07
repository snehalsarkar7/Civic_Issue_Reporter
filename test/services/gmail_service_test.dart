import 'package:civic_issue_reporter/domain/entities/civic_category.dart';
import 'package:civic_issue_reporter/domain/entities/civic_report.dart';
import 'package:civic_issue_reporter/domain/entities/report_status.dart';
import 'package:civic_issue_reporter/domain/entities/status_update.dart';
import 'package:civic_issue_reporter/services/email/gmail_service.dart';
import 'package:civic_issue_reporter/services/firebase/firebase_bootstrap.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('GmailService', () {
    final now = DateTime(2026, 12, 7, 19, 30);
    final report = CivicReport(
      id: 'CIV-2026-000123',
      category: CivicCategory.pothole,
      title: 'Deep pothole near Station Road',
      description: 'Large pothole causing traffic slowdown and safety hazard.',
      additionalNotes: 'Near bus stop #4',
      imagePaths: const ['photo1.jpg'],
      latitude: 27.2160,
      longitude: 75.7001,
      address: 'Station Road, Jaipur',
      status: ReportStatus.submitted,
      createdAt: now,
      updatedAt: now,
      reporterId: 'uid-1',
      reporterName: 'Asha Citizen',
      reporterEmail: 'asha@gmail.com',
      statusHistory: [
        StatusUpdate(
          status: ReportStatus.submitted,
          note: 'Submitted',
          timestamp: now,
        ),
      ],
    );

    test('builds subject and body with report details and Google Maps link', () {
      final subject = GmailService.buildSubject(report);
      final body = GmailService.buildBody(report);

      expect(subject, contains('Pothole'));
      expect(subject, contains('Deep pothole near Station Road'));
      expect(subject, contains('CIV-2026-000123'));

      expect(body, contains('Tracking ID: CIV-2026-000123'));
      expect(body, contains('Location Address: Station Road, Jaipur'));
      expect(body, contains('27.21600, 75.70010'));
      expect(body, contains('https://www.google.com/maps/search/?api=1&query=27.216,75.7001'));
      expect(body, contains('Asha Citizen (asha@gmail.com)'));
      expect(body, contains('Evidence Photos Attached in App: 1 photo(s)'));
    });

    test('builds valid Gmail compose URI and mailto URI', () {
      final gmailUri = GmailService.buildGmailComposeUri(
        recipientEmail: 'civic.helpdesk@municipality.gov',
        subject: 'Issue Subject',
        body: 'Issue Body',
      );
      expect(gmailUri.scheme, 'https');
      expect(gmailUri.host, 'mail.google.com');
      expect(gmailUri.queryParameters['to'], 'civic.helpdesk@municipality.gov');
      expect(gmailUri.queryParameters['su'], 'Issue Subject');
      expect(gmailUri.queryParameters['body'], 'Issue Body');

      final mailtoUri = GmailService.buildMailtoUri(
        recipientEmail: 'civic.helpdesk@municipality.gov',
        subject: 'Issue Subject',
        body: 'Issue Body',
      );
      expect(mailtoUri.scheme, 'mailto');
      expect(mailtoUri.path, 'civic.helpdesk@municipality.gov');
      expect(mailtoUri.toString(), contains('subject=Issue%20Subject'));
    });
  });

  group('FirebaseBootstrap', () {
    test('detects placeholder options as unconfigured', () {
      const placeholderOptions = FirebaseOptions(
        apiKey: 'YOUR_WEB_API_KEY',
        appId: 'YOUR_WEB_APP_ID',
        messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
        projectId: 'YOUR_FIREBASE_PROJECT_ID',
      );
      expect(FirebaseBootstrap.hasValidOptions(placeholderOptions), isFalse);
    });

    test('detects real FirebaseOptions as configured', () {
      const realOptions = FirebaseOptions(
        apiKey: 'AIzaSyRealKeyExample123456',
        appId: '1:1234567890:web:abcdef123456',
        messagingSenderId: '1234567890',
        projectId: 'civic-issue-prod',
      );
      expect(FirebaseBootstrap.hasValidOptions(realOptions), isTrue);
    });
  });
}
