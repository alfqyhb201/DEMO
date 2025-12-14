import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/coming_soon_widget.dart';

class CampaignsList extends ConsumerWidget {
  const CampaignsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return const ComingSoonWidget(
      title: 'الحملات',
      subtitle:
          'نعمل حالياً على تطوير نظام إدارة الحملات ليكون أكثر كفاءة وسهولة.',
      icon: Icons.campaign_rounded,
    );
  }
}
