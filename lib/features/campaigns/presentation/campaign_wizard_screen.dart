import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import 'notifiers/campaign_wizard_notifier.dart';
import 'widgets/wizard/components/premium_components.dart';
import 'widgets/wizard/wizard_step_assignment.dart';
import 'widgets/wizard/wizard_step_basic_info.dart';
import 'widgets/wizard/wizard_step_objectives.dart';
import 'widgets/wizard/wizard_step_smart_review.dart';
import 'widgets/wizard/wizard_step_summary.dart';
import 'widgets/wizard/wizard_step_task_review.dart';

class CampaignWizardScreen extends ConsumerStatefulWidget {
  const CampaignWizardScreen({super.key});

  @override
  ConsumerState<CampaignWizardScreen> createState() =>
      _CampaignWizardScreenState();
}

class _CampaignWizardScreenState extends ConsumerState<CampaignWizardScreen> {
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(campaignWizardProvider);
    final notifier = ref.read(campaignWizardProvider.notifier);

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text(
          'إنشاء حملة جديدة',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        elevation: 0,

        
        backgroundColor: AppColors.jabaliBlue,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Stepper
          PremiumStepper(
            currentStep: state.currentStep,
            steps: const [
              'الأساسيات',
              'المراجعة',
              'الأهداف',
              'المهام',
              'التعيين',
              'الملخص',
            ],
            onStepTapped: (index) {
              // Optional: Allow tapping to navigate if step is completed or next
              if (index <= state.currentStep + 1) {
                // We need a method to jump to step in notifier, or just loop
                // For now, let's just disable tapping to enforce wizard flow
                // or implement jumpToStep in notifier later.
              }
            },
          ),

          // Content
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _buildStepContent(state.currentStep, notifier, state),
            ),
          ),

          // Bottom Bar
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: SafeArea(
              child: Row(
                children: [
                  if (state.currentStep > 0) ...[
                    Expanded(
                      flex: 1,
                      child: OutlinedButton(
                        onPressed: notifier.previousStep,
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          side: BorderSide(color: Colors.grey.shade300),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'السابق',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                  ],
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: () {
                        // Validation Logic
                        if (state.currentStep == 0) {
                          if (state.name.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('يرجى إدخال اسم الحملة'),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }
                          if (state.startDate == null ||
                              state.endDate == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'يرجى تحديد تاريخ البداية والنهاية',
                                ),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }
                        } else if (state.currentStep == 2) {
                          if (state.selectedObjectives.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('يرجى اختيار هدف واحد على الأقل'),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }
                        }

                        if (state.currentStep < 5) {
                          notifier.nextStep();
                        } else {
                          if (state.isTemplate) {
                            // Show dialog to save template name
                            showDialog(
                              context: context,
                              builder: (context) {
                                final controller = TextEditingController(
                                  text: state.name,
                                );
                                return PremiumDialog(
                                  title: 'حفظ كقالب',
                                  content: PremiumTextField(
                                    controller: controller,
                                    label: 'اسم القالب',
                                    icon: Icons.save,
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: const Text('إلغاء'),
                                    ),
                                    ElevatedButton(
                                      onPressed: () {
                                        if (controller.text.isNotEmpty) {
                                          notifier.saveTemplate(
                                            controller.text,
                                          );
                                          Navigator.pop(context);
                                          notifier.submitCampaign(context);
                                        }
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.jabaliBlue,
                                        foregroundColor: Colors.white,
                                      ),
                                      child: const Text('حفظ ونشر'),
                                    ),
                                  ],
                                );
                              },
                            );
                          } else {
                            notifier.submitCampaign(context);
                          }
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.jabaliBlue,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        shadowColor: AppColors.jabaliBlue.withOpacity(0.4),
                      ),
                      child: Text(
                        state.currentStep == 5 ? 'نشر الحملة' : 'التالي',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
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

  Widget _buildStepContent(
    int step,
    CampaignWizardNotifier notifier,
    CampaignWizardState state,
  ) {
    switch (step) {
      case 0:
        return WizardStepBasicInfo(notifier: notifier, state: state);
      case 1:
        return WizardStepSmartReview(notifier: notifier, state: state);
      case 2:
        return WizardStepObjectives(notifier: notifier, state: state);
      case 3:
        return WizardStepTaskReview(notifier: notifier, state: state);
      case 4:
        return WizardStepAssignment(notifier: notifier, state: state);
      case 5:
        return WizardStepSummary(notifier: notifier, state: state);
      default:
        return const SizedBox();
    }
  }
}
