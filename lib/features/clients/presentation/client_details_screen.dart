import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:image_picker/image_picker.dart';
import 'package:drift/drift.dart' as drift;
import '../../../core/constants/app_colors.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers/clients_provider.dart';
import '../../../core/widgets/image_viewer_screen.dart';
import '../../../core/widgets/phone_selector_dialog.dart';
import '../../../core/extensions/client_extensions.dart';
import '../../customers/presentation/customer_form_screen.dart';

class ClientDetailsScreen extends ConsumerWidget {
  final int clientId;

  const ClientDetailsScreen({super.key, required this.clientId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final clientsAsync = ref.watch(clientsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('تفاصيل العميل'),
        actions: [
          clientsAsync.when(
            data: (clients) {
              final client = clients.where((c) => c.id == clientId).firstOrNull;
              if (client == null) return const SizedBox();

              // 48-hour edit rule
              final canEdit =
                  DateTime.now().difference(client.createdAt).inHours <= 48;

              if (canEdit) {
                return IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CustomerFormScreen(
                          clientType: client.isAgent ? 'agent' : 'client',
                          clientId: client.id,
                          clientToEdit: client.toCompanion(true),
                        ),
                      ),
                    );
                  },
                );
              } else {
                return const SizedBox(); // Hide edit button if > 48h
              }
            },
            loading: () => const SizedBox(),
            error: (_, __) => const SizedBox(),
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => _showDeleteDialog(context, ref),
          ),
        ],
      ),
      body: clientsAsync.when(
        data: (clients) {
          final client = clients.where((c) => c.id == clientId).firstOrNull;

          if (client == null) {
            return const Center(child: Text('العميل غير موجود'));
          }

          return SingleChildScrollView(
            child: Column(
              children: [
                _buildHeader(context, ref, client),
                _buildContactSection(client),
                if (client.gpsLocation != null) _buildLocationSection(client),
                _buildVisitInfoSection(client),
                if (client.images != null && client.images!.isNotEmpty)
                  _buildImagesSection(client),
                const SizedBox(height: 80),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('خطأ: $error')),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          final clientsAsync = ref.read(clientsProvider);
          clientsAsync.whenData((clients) {
            final client = clients.where((c) => c.id == clientId).firstOrNull;
            if (client != null) {
              PhoneSelectorDialog.show(context, client.shopPhoneNumbers);
            }
          });
        },
        backgroundColor: AppColors.jabaliBlue,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.phone),
        label: const Text('اتصال'),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, WidgetRef ref, Client client) {
    String typeName = client.category ?? 'غير محدد';

    Color importanceColor = AppColors.danger;
    final importance = client.importance ?? 'C';
    if (importance == 'A') importanceColor = AppColors.success;
    if (importance == 'B') importanceColor = AppColors.warning;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.jabaliBlue,
            AppColors.jabaliBlue.withValues(alpha: 0.8),
          ],
        ),
      ),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.grey.shade200,
                  backgroundImage:
                      client.profileImage != null &&
                          File(client.profileImage!).existsSync()
                      ? FileImage(File(client.profileImage!))
                      : null,
                  child: client.profileImage == null
                      ? const Icon(
                          Icons.store,
                          size: 50,
                          color: AppColors.jabaliBlue,
                        )
                      : null,
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: GestureDetector(
                  onTap: () => _changeProfileImage(context, ref, client),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: AppColors.jabaliBlue,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.camera_alt,
                      size: 20,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            client.name,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: [
              _buildBadge(typeName, Colors.white.withValues(alpha: 0.3)),
              _buildBadge(importance, importanceColor),
              if (client.isAgent) _buildBadge('وكيل', AppColors.jabaliGold),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildContactSection(Client client) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.contact_phone, color: AppColors.jabaliBlue),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'معلومات الاتصال',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          if (client.shopPhoneNumbers.isNotEmpty) ...[
            const Text(
              'أرقام المحل:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 8),
            ...client.shopPhoneNumbers.map((phone) => _buildPhoneItem(phone)),
          ],
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(Icons.location_on, size: 20, color: Colors.grey),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  client.address ?? 'لا يوجد عنوان',
                  style: const TextStyle(fontSize: 15),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPhoneItem(String phone) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.jabaliBlue.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const Icon(Icons.phone, size: 20, color: AppColors.jabaliBlue),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              '+967 $phone',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationSection(Client client) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.location_on, color: AppColors.jabaliBlue),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'الموقع الجغرافي',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          GestureDetector(
            onTap: () => _openInMaps(client.gpsLocation!),
            child: Container(
              height: 150,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.grey.shade200,
              ),
              child: Stack(
                children: [
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.jabaliBlue.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.map,
                            size: 40,
                            color: AppColors.jabaliBlue,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'اضغط لفتح الخريطة',
                          style: TextStyle(
                            color: AppColors.jabaliBlue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: 8,
                    left: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        client.gpsLocation!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                        textAlign: TextAlign.center,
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

  Widget _buildVisitInfoSection(Client client) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.calendar_today, color: AppColors.jabaliBlue),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'معلومات الزيارة',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('آخر زيارة:', style: TextStyle(color: Colors.grey)),
              Expanded(
                child: Text(
                  client.lastVisit != null
                      ? '${client.lastVisit!.year}-${client.lastVisit!.month.toString().padLeft(2, '0')}-${client.lastVisit!.day.toString().padLeft(2, '0')}'
                      : 'غير محدد',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('مستوى الولاء:', style: TextStyle(color: Colors.grey)),
              _buildBadge(
                client.loyaltyLevel ?? 'غير محدد',
                AppColors.jabaliGold,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildImagesSection(Client client) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.photo_library, color: AppColors.jabaliBlue),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'صور المحل',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: client.images?.length ?? 0,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ImageViewerScreen(
                          imagePaths: client.images ?? [],
                          initialIndex: index,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    margin: const EdgeInsets.only(left: 12),
                    width: 120,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: File(client.images![index]).existsSync()
                          ? Image.file(
                              File(client.images![index]),
                              fit: BoxFit.cover,
                            )
                          : Container(
                              color: Colors.grey.shade200,
                              child: const Icon(Icons.image, size: 40),
                            ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _changeProfileImage(
    BuildContext context,
    WidgetRef ref,
    Client client,
  ) async {
    final ImagePicker picker = ImagePicker();

    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_camera),
              title: const Text('التقاط صورة'),
              onTap: () async {
                Navigator.pop(context);
                final XFile? photo = await picker.pickImage(
                  source: ImageSource.camera,
                );
                if (photo != null) {
                  await ref
                      .read(clientControllerProvider.notifier)
                      .updateClient(
                        client
                            .copyWith(profileImage: drift.Value(photo.path))
                            .toCompanion(true),
                      );
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('اختيار من المعرض'),
              onTap: () async {
                Navigator.pop(context);
                final XFile? photo = await picker.pickImage(
                  source: ImageSource.gallery,
                );
                if (photo != null) {
                  await ref
                      .read(clientControllerProvider.notifier)
                      .updateClient(
                        client
                            .copyWith(profileImage: drift.Value(photo.path))
                            .toCompanion(true),
                      );
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  void _openInMaps(String gpsLocation) async {
    final coords = gpsLocation.split(',');
    if (coords.length == 2) {
      final url = Uri.parse(
        'https://www.google.com/maps/search/?api=1&query=${coords[0]},${coords[1]}',
      );
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      }
    }
  }

  void _showDeleteDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('حذف العميل'),
        content: const Text('هل أنت متأكد من حذف هذا العميل؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () async {
              await ref
                  .read(clientControllerProvider.notifier)
                  .deleteClient(clientId);
              if (context.mounted) {
                Navigator.pop(context);
                Navigator.pop(context);
              }
            },
            style: TextButton.styleFrom(foregroundColor: AppColors.danger),
            child: const Text('حذف'),
          ),
        ],
      ),
    );
  }
}
