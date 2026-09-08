import 'package:civic_issue_reporter/core/theme/app_colors.dart';
import 'package:civic_issue_reporter/domain/entities/civic_category.dart';
import 'package:civic_issue_reporter/domain/entities/report_status.dart';
import 'package:civic_issue_reporter/presentation/widgets/category_chip.dart';
import 'package:civic_issue_reporter/presentation/widgets/stat_card.dart';
import 'package:civic_issue_reporter/presentation/widgets/status_badge.dart';
import 'package:civic_issue_reporter/presentation/widgets/step_progress_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Civic Issue Reporter Widget Tests', () {
    testWidgets('StatusBadge renders correct label and icon', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: StatusBadge(status: ReportStatus.inProgress),
          ),
        ),
      );

      expect(find.text('In Progress'), findsOneWidget);
      expect(find.byIcon(Icons.construction_rounded), findsOneWidget);
    });

    testWidgets('CategoryChip displays category name and icon', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CategoryChip(category: CivicCategory.pothole),
          ),
        ),
      );

      expect(find.text('Pothole'), findsOneWidget);
      expect(find.byIcon(Icons.warning_amber_rounded), findsOneWidget);
    });

    testWidgets('StatCard displays value and title accurately', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: StatCard(
              title: 'Resolved Issues',
              value: '14',
              icon: Icons.check_circle_outline,
              accentColor: AppColors.success,
            ),
          ),
        ),
      );

      expect(find.text('14'), findsOneWidget);
      expect(find.text('Resolved Issues'), findsOneWidget);
      expect(find.byIcon(Icons.check_circle_outline), findsOneWidget);
    });

    testWidgets('StepProgressBar renders all 5 step labels', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: StepProgressBar(currentStep: 2),
          ),
        ),
      );

      expect(find.text('Category'), findsOneWidget);
      expect(find.text('Evidence'), findsOneWidget);
      expect(find.text('Location'), findsOneWidget);
      expect(find.text('Details'), findsOneWidget);
      expect(find.text('Review'), findsOneWidget);
    });
  });
}
