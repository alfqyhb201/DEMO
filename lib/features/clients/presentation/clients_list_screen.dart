import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/client_classifications.dart';
import '../../../core/widgets/speed_dial_fab.dart';
import '../../customers/presentation/customer_form_screen.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers/clients_provider.dart';

class ClientsListScreen extends ConsumerStatefulWidget {
  const ClientsListScreen({super.key});

  @override
  ConsumerState<ClientsListScreen> createState() => _ClientsListScreenState();
}

class _ClientsListScreenState extends ConsumerState<ClientsListScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedFilter = 'الكل';
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        setState(() {
          _selectedFilter = 'الكل'; // Reset filter when changing tabs
        });
      } else {
        setState(() {}); // Rebuild to update FAB
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('إدارة العملاء والموظفين'),
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: 'العملاء'),
            Tab(text: 'الوكلاء'),
            Tab(text: 'الموظفين'),
          ],
        ),
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildFilterChips(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildClientsList(isAgent: false),
                _buildClientsList(isAgent: true),
                _buildEmployeesList(),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: _buildFab(),
    );
  }

  Widget _buildFab() {
    if (_tabController.index == 2) {
      return FloatingActionButton.extended(
        onPressed: () => context.push('/add-employee'),
        label: const Text('إضافة موظف'),
        icon: const Icon(Icons.person_add),
        backgroundColor: AppColors.jabaliBlue,
      );
    }

    return SpeedDialFAB(
      children: [
        SpeedDialChild(
          label: 'إضافة تاجر',
          icon: Icons.store,
          backgroundColor: AppColors.jabaliBlue,
          onTap: () async {
            await Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const CustomerFormScreen(clientType: 'client'),
              ),
            );
          },
        ),
        SpeedDialChild(
          label: 'إضافة وكيل',
          icon: Icons.business,
          backgroundColor: AppColors.jabaliGold,
          onTap: () async {
            await Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const CustomerFormScreen(clientType: 'agent'),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: TextField(
        onChanged: (value) => setState(() => _searchQuery = value),
        decoration: InputDecoration(
          hintText: _tabController.index == 2 ? 'بحث باسم الموظف...' : 'بحث باسم التاجر أو المنطقة...',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () => setState(() => _searchQuery = ''),
                )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.grey.shade100,
        ),
      ),
    );
  }

  Widget _buildFilterChips() {
    List<String> filters;
    if (_tabController.index == 2) {
      filters = ['الكل', 'مدير', 'محاسب', 'مهندس', 'فني', 'مبيعات', 'عامل', 'أخرى'];
    } else {
      filters = ['الكل', ...ClientClassifications.types];
    }

    return Container(
      height: 60,
      color: Colors.white,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: filters.length,
        itemBuilder: (context, index) {
          final filter = filters[index];
          final isSelected = _selectedFilter == filter;

          return Padding(
            padding: const EdgeInsets.only(left: 8),
            child: FilterChip(
              label: Text(filter),
              selected: isSelected,
              onSelected: (selected) {
                setState(() => _selectedFilter = filter);
              },
              backgroundColor: Colors.grey.shade100,
              selectedColor: AppColors.jabaliBlue.withValues(alpha: 0.2),
              labelStyle: TextStyle(
                color: isSelected ? AppColors.jabaliBlue : Colors.black87,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildClientsList({required bool isAgent}) {
    final clientsAsync = ref.watch(filteredClientsProvider(
      ClientFilter(query: _searchQuery, type: _selectedFilter)
    ));
    final classificationMapAsync = ref.watch(classificationMapProvider);

    return clientsAsync.when(
      data: (clients) {
        final filtered = clients.where((c) => c.isAgent == isAgent).toList();
        
        if (filtered.isEmpty) {
          return _buildEmptyState(isAgent ? 'لا يوجد وكلاء' : 'لا يوجد عملاء');
        }
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: filtered.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            return _buildClientCard(filtered[index], classificationMapAsync);
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(child: Text('Error: $error')),
    );
  }

  Widget _buildEmployeesList() {
    final employeesAsync = ref.watch(filteredEmployeesProvider(_searchQuery));
    
    return employeesAsync.when(
      data: (employees) {
        var filtered = employees;
        if (_selectedFilter != 'الكل') {
          filtered = filtered.where((e) => e.empRole == _selectedFilter).toList();
        }

        if (filtered.isEmpty) {
          return _buildEmptyState('لا يوجد موظفين');
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: filtered.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            return _buildEmployeeCard(filtered[index]);
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(child: Text('Error: $error')),
    );
  }

  Widget _buildClientCard(Client client, AsyncValue<Map<int, String>> classificationMapAsync) {
    Color importanceColor;
    final importance = client.importance ?? 'C';
    switch (importance) {
      case 'A':
        importanceColor = AppColors.success;
        break;
      case 'B':
        importanceColor = AppColors.warning;
        break;
      default:
        importanceColor = AppColors.danger;
    }
    
    final daysSinceVisit = DateTime.now().difference(client.updatedAt).inDays;
        
    String typeName = 'غير محدد';
    if (client.classificationId != null) {
      classificationMapAsync.whenData((map) {
        typeName = map[client.classificationId] ?? 'غير محدد';
      });
    }

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () {
          context.push('/client-details/${client.id}');
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: client.isAgent 
                          ? AppColors.jabaliGold.withValues(alpha: 0.1)
                          : AppColors.jabaliBlue.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      client.isAgent ? Icons.business : Icons.store,
                      color: client.isAgent ? AppColors.jabaliGold : AppColors.jabaliBlue,
                      size: 24
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          client.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                typeName,
                                style: const TextStyle(fontSize: 11),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: importanceColor.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: importanceColor, width: 1.5),
                              ),
                              child: Text(
                                importance,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: importanceColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(Icons.location_on_outlined, size: 16, color: Colors.grey),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      client.address,
                      style: const TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.access_time, size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(
                        'آخر زيارة: منذ $daysSinceVisit ${daysSinceVisit == 1 ? 'يوم' : 'أيام'}',
                        style: const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                  TextButton.icon(
                    onPressed: () => context.push('/client-details/${client.id}'),
                    icon: const Icon(Icons.arrow_forward, size: 16),
                    label: const Text('التفاصيل'),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.jabaliBlue,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmployeeCard(ClientEmployee employee) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.purple.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.person, color: Colors.purple, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    employee.name,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      employee.empRole,
                      style: const TextStyle(fontSize: 11),
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.phone, color: AppColors.jabaliBlue),
              onPressed: () {
                // Call employee
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: 80, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          Text(message,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              )),
        ],
      ),
    );
  }
}
