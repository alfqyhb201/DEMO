import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/services/sync_service.dart';
import '../../../core/providers/tasks_provider.dart';
import 'widgets/campaign_card.dart';
import 'campaign_details_screen.dart';
import 'campaign_wizard_screen.dart';

class CampaignsListScreen extends ConsumerStatefulWidget {
  const CampaignsListScreen({super.key});

  @override
  ConsumerState<CampaignsListScreen> createState() =>
      _CampaignsListScreenState();
}

class _CampaignsListScreenState extends ConsumerState<CampaignsListScreen> {
  @override
  Widget build(BuildContext context) {
    final campaignsAsync = ref.watch(allCampaignsProvider);
    final tasksAsync = ref.watch(allTasksProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'الحملات',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.jabaliBlue, Color(0xFF1A237E)],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.sync, color: Colors.white),
            onPressed: () async {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('جاري مزامنة البيانات...'),
                  duration: Duration(seconds: 1),
                ),
              );
              await ref.read(syncServiceProvider).syncAll();
              // Streams update automatically, no need to refresh manually
            },
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(color: AppColors.background),
        child: campaignsAsync.when(
          data: (campaigns) {
            if (campaigns.isEmpty) {
              return _buildEmptyState(context);
            }

            return tasksAsync.when(
              data: (tasks) {
                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: campaigns.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    final campaign = campaigns[index];
                    final campaignTasks = tasks
                        .where((t) => t.campaignId == campaign.id)
                        .toList();
                    final completedTasks = campaignTasks
                        .where(
                          (t) => t.status == 'done' || t.status == 'completed',
                        )
                        .length;

                    return CampaignCard(
                      campaign: campaign,
                      tasksCount: campaignTasks.length,
                      completedTasksCount: completedTasks,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                CampaignDetailsScreen(campaignId: campaign.id),
                          ),
                        );
                      },
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, s) => Center(child: Text('Error loading tasks: $e')),
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, s) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 48, color: Colors.red),
                const SizedBox(height: 16),
                Text('حدث خطأ: $e'),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const CampaignWizardScreen(),
            ),
          );
        },
        label: const Text(
          'حملة جديدة',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        icon: const Icon(Icons.add),
        backgroundColor: AppColors.jabaliBlue,
        elevation: 4,
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.jabaliBlue.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.campaign_outlined,
              size: 64,
              color: AppColors.jabaliBlue.withOpacity(0.5),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'لا توجد حملات حالياً',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'ابدأ بإنشاء حملة تسويقية جديدة',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
