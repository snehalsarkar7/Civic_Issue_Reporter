import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../controllers/create_report_controller.dart';
import '../../widgets/step_progress_bar.dart';
import '../success/report_success_screen.dart';
import 'steps/step_category.dart';
import 'steps/step_description.dart';
import 'steps/step_location.dart';
import 'steps/step_photos.dart';
import 'steps/step_review.dart';

/// 5-Step Civic Report Creation Screen.
class CreateReportScreen extends ConsumerStatefulWidget {
  const CreateReportScreen({super.key});

  @override
  ConsumerState<CreateReportScreen> createState() => _CreateReportScreenState();
}

class _CreateReportScreenState extends ConsumerState<CreateReportScreen> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(createReportControllerProvider);
    final controller = ref.read(createReportControllerProvider.notifier);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // Synchronize page view when state changes programmatically
    ref.listen<CreateReportState>(createReportControllerProvider, (previous, next) {
      if (previous?.currentStep != next.currentStep && _pageController.hasClients) {
        if (_pageController.page?.round() != next.currentStep) {
          _pageController.animateToPage(
            next.currentStep,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        }
      }
    });

    final isLastStep = state.currentStep == 4;
    final isCurrentStepValid = state.isStepValid(state.currentStep);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Report Civic Issue'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () {
            if (state.currentStep > 0) {
              controller.previousStep();
            } else {
              Navigator.of(context).pop();
            }
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.close_rounded),
            tooltip: 'Cancel',
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
      body: Column(
        children: [
          // Step Progress Bar
          StepProgressBar(
            currentStep: state.currentStep,
            totalSteps: 5,
            onStepTapped: (step) => controller.setStep(step),
          ),

          const Divider(height: 1),

          // Multi-Step Page View
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(), // Managed strictly via wizard buttons
              children: const [
                StepCategory(),
                StepPhotos(),
                StepLocation(),
                StepDescription(),
                StepReview(),
              ],
            ),
          ),

          // Bottom Action Bar (Back / Next / Submit)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: BoxDecoration(
              color: isDark ? theme.colorScheme.surface : Colors.white,
              border: Border(
                top: BorderSide(color: theme.colorScheme.outline.withValues(alpha: 0.6)),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  // Back Button (shown after step 0)
                  if (state.currentStep > 0) ...[
                    OutlinedButton(
                      onPressed: state.isSubmitting ? null : () => controller.previousStep(),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(90, 50),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                      ),
                      child: const Text('Back'),
                    ),
                    const SizedBox(width: 12),
                  ],

                  // Next / Submit Button
                  Expanded(
                    child: ElevatedButton(
                      onPressed: (!isCurrentStepValid && !isLastStep) || state.isSubmitting
                          ? null
                          : () async {
                              if (!isLastStep) {
                                controller.nextStep();
                              } else {
                                // Submit Report
                                final report = await controller.submitReport();
                                if (report != null && context.mounted) {
                                  Navigator.of(context).pushReplacement(
                                    MaterialPageRoute(
                                      builder: (_) => ReportSuccessScreen(report: report),
                                    ),
                                  );
                                } else if (state.submissionError != null && context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(state.submissionError!),
                                      backgroundColor: AppColors.error,
                                    ),
                                  );
                                }
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                        backgroundColor: isLastStep ? AppColors.success : AppColors.primary,
                        foregroundColor: Colors.white,
                      ),
                      child: state.isSubmitting
                          ? const SizedBox(
                              height: 22,
                              width: 22,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2.5,
                              ),
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  isLastStep ? 'Submit Report' : 'Continue',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Icon(
                                  isLastStep ? Icons.check_circle_rounded : Icons.arrow_forward_rounded,
                                  size: 18,
                                ),
                              ],
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
