import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/services/auth_service.dart';
import 'admin_repository.dart';
import '../../campaigns/domain/campaign_model.dart';
import '../../tasks/domain/task_model.dart';

final adminRepositoryProvider = Provider<AdminRepository>((ref) {
  return AdminRepository(ref.read(authServiceProvider));
});

final adminStatsProvider = FutureProvider<Map<String, dynamic>>((ref) async {
  final repository = ref.read(adminRepositoryProvider);
  return repository.getDashboardStats();
});

final adminCampaignsProvider = FutureProvider.family<List<Campaign>, String?>((
  ref,
  status,
) async {
  final repository = ref.read(adminRepositoryProvider);
  return repository.getCampaigns(status: status);
});

final adminTasksProvider = FutureProvider.family<List<Task>, AdminTaskFilter>((
  ref,
  filter,
) async {
  final repository = ref.read(adminRepositoryProvider);
  return repository.getTasks(
    status: filter.status,
    assigneeId: filter.assigneeId,
  );
});

class AdminTaskFilter {
  final String? status;
  final int? assigneeId;

  const AdminTaskFilter({this.status, this.assigneeId});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is AdminTaskFilter &&
        other.status == status &&
        other.assigneeId == assigneeId;
  }

  @override
  int get hashCode => status.hashCode ^ assigneeId.hashCode;
}

final adminUsersProvider =
    FutureProvider.family<List<Map<String, dynamic>>, String?>((
      ref,
      role,
    ) async {
      final repository = ref.read(adminRepositoryProvider);
      return repository.getUsers(role: role);
    });

final adminTemplatesProvider = FutureProvider<List<Map<String, dynamic>>>((
  ref,
) async {
  final repository = ref.read(adminRepositoryProvider);
  return repository.getTemplates();
});

final adminTemplateDetailsProvider =
    FutureProvider.family<Map<String, dynamic>, int>((ref, id) async {
      final repository = ref.read(adminRepositoryProvider);
      return repository.getTemplate(id);
    });
