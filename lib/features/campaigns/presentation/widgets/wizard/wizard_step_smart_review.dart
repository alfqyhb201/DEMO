import 'package:flutter/material.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../domain/wizard_models.dart';
import '../../notifiers/campaign_wizard_notifier.dart';
import 'dialogs/location_selection_dialog.dart';

class WizardStepSmartReview extends StatelessWidget {
  final CampaignWizardNotifier notifier;
  final CampaignWizardState state;

  const WizardStepSmartReview({
    super.key,
    required this.notifier,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    final hasSuggestions = state.smartSuggestions.isNotEmpty;
    final hasFeedback = state.suggestionFeedback.isNotEmpty;

    if (!hasSuggestions && !hasFeedback) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle_outline, size: 64, color: Colors.green),
            SizedBox(height: 16),
            Text(
              'لا توجد اقتراحات ذكية. يمكنك المتابعة.',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'المراجعة الذكية 🧠',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            hasSuggestions
                ? 'وجدنا بعض البيانات التي قد تحتاج لتحديث'
                : 'تمت مراجعة جميع الاقتراحات بنجاح!',
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),

          // Show Feedback for handled suggestions
          ...state.suggestionFeedback.entries.map(
            (entry) => _buildFeedbackCard(entry.value),
          ),

          if (hasFeedback && hasSuggestions) const SizedBox(height: 16),

          // Show remaining suggestions
          ...state.smartSuggestions.map(
            (suggestion) => _buildSuggestionCard(context, suggestion),
          ),
        ],
      ),
    );
  }

  Widget _buildFeedbackCard(String message) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.green.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.green),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestionCard(
    BuildContext context,
    SmartSuggestion suggestion,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.jabaliGold.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: AppColors.jabaliGold.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.jabaliGold.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.lightbulb, color: AppColors.jabaliGold),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  suggestion.message,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => notifier.skipSuggestion(suggestion.id),
                  child: const Text('تجاهل'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => _handleUpdateSuggestion(context, suggestion),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.jabaliBlue,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('مراجعة وتحديث'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _handleUpdateSuggestion(
    BuildContext context,
    SmartSuggestion suggestion,
  ) async {
    if (suggestion.field == 'date') {
      final picked = await showDateRangePicker(
        context: context,
        firstDate: DateTime.now(),
        lastDate: DateTime.now().add(const Duration(days: 365)),
        initialDateRange: DateTimeRange(
          start: DateTime.now(),
          end: DateTime.now().add(const Duration(days: 7)),
        ),
      );

      if (picked != null) {
        notifier.updateBasicInfo(startDate: picked.start, endDate: picked.end);
        notifier.completeSuggestion(suggestion.id, 'تم تحديث التاريخ بنجاح');
      }
    } else if (suggestion.field == 'location') {
      showDialog(
        context: context,
        builder: (context) => LocationSelectionDialog(
          onSelect: (loc) {
            notifier.updateBasicInfo(location: loc);
            notifier.completeSuggestion(suggestion.id, 'تم تحديث الموقع بنجاح');
          },
        ),
      );
    } else {
      // Default fallback
      notifier.acceptSuggestion(suggestion.id);
    }
  }
}
