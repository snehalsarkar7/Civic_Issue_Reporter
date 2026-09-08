import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../controllers/create_report_controller.dart';

/// Step 4: Add Issue Description & Details
class StepDescription extends ConsumerStatefulWidget {
  const StepDescription({super.key});

  @override
  ConsumerState<StepDescription> createState() => _StepDescriptionState();
}

class _StepDescriptionState extends ConsumerState<StepDescription> {
  late TextEditingController _titleController;
  late TextEditingController _descController;
  late TextEditingController _notesController;

  @override
  void initState() {
    super.initState();
    final state = ref.read(createReportControllerProvider);
    _titleController = TextEditingController(text: state.title);
    _descController = TextEditingController(text: state.description);
    _notesController = TextEditingController(text: state.additionalNotes ?? '');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(createReportControllerProvider);
    final controller = ref.read(createReportControllerProvider.notifier);
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Describe the Issue',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: theme.colorScheme.onSurface,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Provide helpful context to ensure municipal workers understand the severity and scope of the problem.',
            style: TextStyle(
              fontSize: 14,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.65),
              height: 1.35,
            ),
          ),
          const SizedBox(height: 20),

          // Title / Short Summary Field
          Text(
            'Issue Title *',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _titleController,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              hintText: 'e.g. Large pothole near metro station entrance',
              prefixIcon: Icon(Icons.title_rounded, color: AppColors.primaryLight),
            ),
            onChanged: (val) => controller.setTitle(val),
          ),

          const SizedBox(height: 20),

          // Detailed Description Field
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Detailed Description *',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              Text(
                '${state.description.length} chars (min 10)',
                style: TextStyle(
                  fontSize: 12,
                  color: state.description.trim().length >= 10
                      ? AppColors.success
                      : AppColors.primaryLight,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _descController,
            maxLines: 5,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              hintText:
                  'Tell us what happened, exact location specifics, danger posed to citizens, or anything else that may help resolve it quickly...',
              alignLabelWithHint: true,
            ),
            onChanged: (val) => controller.setDescription(val),
          ),

          const SizedBox(height: 20),

          // Optional Additional Notes Field
          Text(
            'Additional Information (Optional)',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _notesController,
            maxLines: 2,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              hintText: 'e.g. Landmark: Opposite SBI Bank, Pole #SL-142',
              prefixIcon: Icon(Icons.note_alt_outlined, color: AppColors.secondary),
            ),
            onChanged: (val) => controller.setAdditionalNotes(val),
          ),

          const SizedBox(height: 24),

          // Civic Guidelines Card
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.primaryContainer,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.primaryLight.withValues(alpha: 0.2)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.shield_outlined,
                  color: AppColors.primary,
                  size: 20,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Your report is logged under public transparency laws to track resolution turnaround time and department accountability.',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.onPrimaryContainer,
                      height: 1.35,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
