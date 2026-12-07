import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/utils/date_formatter.dart';
import '../../domain/entities/civic_report.dart';

/// Formats civic issue reports and launches Gmail / email compose flows.
class GmailService {
  static const List<String> suggestedAuthorityEmails = [
    'civic.helpdesk@municipality.gov',
    'roads.maintenance@city.gov',
    'sanitation.dept@city.gov',
  ];

  static String buildSubject(CivicReport report) {
    return '[Civic Issue] ${report.category.name}: ${report.title} (${report.id})';
  }

  static String buildBody(CivicReport report) {
    final buffer = StringBuffer()
      ..writeln('Dear Municipal Support Team,')
      ..writeln()
      ..writeln('Please find the details of a civic issue reported via Civic Issue Reporter:')
      ..writeln()
      ..writeln('Tracking ID: ${report.id}')
      ..writeln('Category: ${report.category.name}')
      ..writeln('Title: ${report.title}')
      ..writeln('Description: ${report.description}');

    if (report.additionalNotes != null && report.additionalNotes!.trim().isNotEmpty) {
      buffer.writeln('Additional Notes: ${report.additionalNotes!.trim()}');
    }

    buffer
      ..writeln()
      ..writeln('Location Address: ${report.address}')
      ..writeln(
        'GPS Coordinates: ${report.latitude.toStringAsFixed(5)}, ${report.longitude.toStringAsFixed(5)}',
      )
      ..writeln(
        'Map Link: https://www.google.com/maps/search/?api=1&query=${report.latitude},${report.longitude}',
      )
      ..writeln('Submitted At: ${DateFormatter.formatFull(report.createdAt)}');

    if (report.reporterName != null && report.reporterName!.isNotEmpty) {
      final emailPart = (report.reporterEmail != null && report.reporterEmail!.isNotEmpty)
          ? ' (${report.reporterEmail})'
          : '';
      buffer.writeln('Reported By: ${report.reporterName}$emailPart');
    }

    if (report.imagePaths.isNotEmpty) {
      buffer
        ..writeln()
        ..writeln(
          'Evidence Photos Attached in App: ${report.imagePaths.length} photo(s) '
          '(please attach from your device if required).',
        );
    }

    buffer
      ..writeln()
      ..writeln('Thank you,')
      ..writeln(report.reporterName ?? 'Concerned Citizen');

    return buffer.toString();
  }

  static Uri buildGmailComposeUri({
    required String recipientEmail,
    required String subject,
    required String body,
  }) {
    return Uri.https('mail.google.com', '/mail/', {
      'view': 'cm',
      'fs': '1',
      'to': recipientEmail.trim(),
      'su': subject,
      'body': body,
    });
  }

  static Uri buildMailtoUri({
    required String recipientEmail,
    required String subject,
    required String body,
  }) {
    final encodedSubject = Uri.encodeComponent(subject);
    final encodedBody = Uri.encodeComponent(body);
    return Uri.parse(
      'mailto:${recipientEmail.trim()}?subject=$encodedSubject&body=$encodedBody',
    );
  }

  /// Opens Gmail compose (on web or mobile fallback) or the default mail app
  /// pre-populated with the civic issue report.
  static Future<bool> submitIssueViaGmail({
    required CivicReport report,
    required String recipientEmail,
  }) async {
    final subject = buildSubject(report);
    final body = buildBody(report);

    final gmailUri = buildGmailComposeUri(
      recipientEmail: recipientEmail,
      subject: subject,
      body: body,
    );
    final mailtoUri = buildMailtoUri(
      recipientEmail: recipientEmail,
      subject: subject,
      body: body,
    );

    if (kIsWeb) {
      if (await launchUrl(gmailUri, mode: LaunchMode.externalApplication)) {
        return true;
      }
      return launchUrl(mailtoUri, mode: LaunchMode.externalApplication);
    }

    if (await canLaunchUrl(mailtoUri)) {
      if (await launchUrl(mailtoUri, mode: LaunchMode.externalApplication)) {
        return true;
      }
    }
    return launchUrl(gmailUri, mode: LaunchMode.externalApplication);
  }
}
