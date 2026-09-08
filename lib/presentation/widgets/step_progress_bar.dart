import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// 5-step wizard progress indicator: `1 ── 2 ── 3 ── 4 ── 5`
class StepProgressBar extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final Function(int)? onStepTapped;

  const StepProgressBar({
    super.key,
    required this.currentStep,
    this.totalSteps = 5,
    this.onStepTapped,
  });

  static const List<String> stepLabels = [
    'Category',
    'Evidence',
    'Location',
    'Details',
    'Review',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        children: [
          Row(
            children: List.generate(totalSteps * 2 - 1, (index) {
              // Even index: Step Circle
              if (index.isEven) {
                final stepIndex = index ~/ 2;
                final isCompleted = stepIndex < currentStep;
                final isCurrent = stepIndex == currentStep;

                return GestureDetector(
                  onTap: () {
                    if (onStepTapped != null && stepIndex <= currentStep) {
                      onStepTapped!(stepIndex);
                    }
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isCompleted
                          ? AppColors.success
                          : isCurrent
                              ? AppColors.primaryLight
                              : (isDark ? AppColors.darkSurfaceVariant : AppColors.lightSurfaceVariant),
                      border: Border.all(
                        color: isCurrent
                            ? AppColors.primaryLight
                            : isCompleted
                                ? AppColors.success
                                : (isDark ? AppColors.darkCardBorder : AppColors.lightCardBorder),
                        width: isCurrent ? 2 : 1.5,
                      ),
                      boxShadow: isCurrent
                          ? [
                              BoxShadow(
                                color: AppColors.primaryLight.withValues(alpha: 0.35),
                                blurRadius: 8,
                                spreadRadius: 1,
                              ),
                            ]
                          : null,
                    ),
                    child: Center(
                      child: isCompleted
                          ? const Icon(Icons.check, size: 16, color: Colors.white)
                          : Text(
                              '${stepIndex + 1}',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: isCurrent || isCompleted
                                    ? Colors.white
                                    : (isDark ? AppColors.darkTextMuted : AppColors.lightTextMuted),
                              ),
                            ),
                    ),
                  ),
                );
              }

              // Odd index: Connecting Line
              final stepIndex = index ~/ 2;
              final isPassed = stepIndex < currentStep;

              return Expanded(
                child: Container(
                  height: 3,
                  decoration: BoxDecoration(
                    color: isPassed
                        ? AppColors.success
                        : (isDark ? AppColors.darkCardBorder : AppColors.lightCardBorder),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(totalSteps, (stepIndex) {
              final isCurrent = stepIndex == currentStep;
              final isCompleted = stepIndex < currentStep;

              return SizedBox(
                width: 58,
                child: Text(
                  stepLabels[stepIndex],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: isCurrent ? FontWeight.w700 : FontWeight.w500,
                    color: isCurrent
                        ? AppColors.primaryLight
                        : isCompleted
                            ? AppColors.success
                            : (isDark ? AppColors.darkTextMuted : AppColors.lightTextMuted),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
