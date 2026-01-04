import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/shimmer_loading_list.dart';
import '../../data/campaign_repository.dart';
import '../../domain/campaign_model.dart';
import '../campaign_details_screen.dart';
import 'management_campaign_card.dart';

class CampaignsList extends ConsumerWidget {
  const CampaignsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final campaignsFuture = ref.watch(campaignsFutureProvider);

    return campaignsFuture.when(
      data: (campaigns) {
        if (campaigns.isEmpty) {
          return _buildEmptyState();
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: campaigns.length,
          itemBuilder: (context, index) {
            return _buildCampaignCard(context, campaigns[index]);
          },
        );
      },
      loading: () => ShimmerLoadingList(),
      error: (error, stack) => Center(child: Text('Error: $error')),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.campaign_outlined, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            'لا توجد حملات نشطة حالياً',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCampaignCard(BuildContext context, Campaign campaign) {
    return ManagementCampaignCard(
      campaign: campaign,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CampaignDetailsScreen(
              campaignId: campaign.id,
              campaign: campaign,
            ),
          ),
        );
      },
    );
  }
}

final campaignsFutureProvider = FutureProvider<List<Campaign>>((ref) async {
  final repository = ref.watch(campaignRepositoryProvider);
  return repository.getCampaigns();
});
