import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/auth_service.dart';
import '../widgets/movement_details_sheet.dart';

class AdminHistoryTab extends ConsumerStatefulWidget {
  const AdminHistoryTab({super.key});

  @override
  ConsumerState<AdminHistoryTab> createState() => _AdminHistoryTabState();
}

class _AdminHistoryTabState extends ConsumerState<AdminHistoryTab> {
  List<dynamic> _movements = [];
  bool _isLoading = true;
  String? _error;
  int _page = 1;
  bool _hasMore = true;
  final ScrollController _scrollController = ScrollController();
  Set<String> _selectedScope = {
    'others',
  }; // Default to others (Employee Operations) as it's more likely for admin

  @override
  void initState() {
    super.initState();
    _fetchMovements();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 200 &&
        !_isLoading &&
        _hasMore) {
      _fetchMovements();
    }
  }

  Future<void> _fetchMovements() async {
    if (!_hasMore) return;

    setState(() => _isLoading = true);

    try {
      final authService = ref.read(authServiceProvider);
      final token = await authService.getToken();
      final scope = _selectedScope.first;
      final url = Uri.parse(
        '${ApiConstants.baseUrl}/stock-movements?page=$_page&scope=$scope',
      );

      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      print('DEBUG: History Response Status: ${response.statusCode}');
      // print('DEBUG: History Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        // Laravel pagination structure:
        // { success: true, data: { current_page: 1, data: [...], ... } }
        final List newItems = data['data']['data'];
        final meta = data['data'];

        setState(() {
          if (_page == 1) {
            _movements = newItems;
          } else {
            _movements.addAll(newItems);
          }

          _hasMore =
              newItems.isNotEmpty && (data['data']['next_page_url'] != null);
          _page++;
          _isLoading = false;
        });
      } else {
        throw Exception('Failed to load history: ${response.statusCode}');
      }
    } catch (e) {
      print('DEBUG: History Error: $e');
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  Future<void> _refresh() async {
    _page = 1;
    _hasMore = true;
    _movements.clear(); // Clear existing to avoid confusion
    await _fetchMovements();
  }

  void _onScopeChanged(Set<String> newSelection) {
    setState(() {
      _selectedScope = newSelection;
      _page = 1;
      _hasMore = true;
      _movements = [];
      _isLoading = true;
    });
    _fetchMovements();
  }

  Color _getTypeColor(String type) {
    switch (type) {
      case 'in':
        return Colors.green;
      case 'out':
        return Colors.red;
      case 'return':
        return Colors.blue;
      case 'adjustment':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  String _getTypeLabel(String type) {
    switch (type) {
      case 'in':
        return 'إضافة';
      case 'out':
        return 'صرف';
      case 'return':
        return 'مرتجع';
      case 'adjustment':
        return 'تسويه';
      default:
        return type;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: SegmentedButton<String>(
            segments: const [
              ButtonSegment<String>(
                value: 'others',
                label: Text('عمليات الموظفين'),
                icon: Icon(Icons.people_outline),
              ),
              ButtonSegment<String>(
                value: 'my_operations',
                label: Text('عملياتي'),
                icon: Icon(Icons.person_outline),
              ),
            ],
            selected: _selectedScope,
            onSelectionChanged: _onScopeChanged,
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.resolveWith<Color?>((
                Set<WidgetState> states,
              ) {
                if (states.contains(WidgetState.selected)) {
                  return AppColors.jabaliBlue;
                }
                return null;
              }),
              foregroundColor: WidgetStateProperty.resolveWith<Color?>((
                Set<WidgetState> states,
              ) {
                if (states.contains(WidgetState.selected)) {
                  return Colors.white;
                }
                return AppColors.textPrimary;
              }),
            ),
          ),
        ),
        Expanded(child: _buildContent()),
      ],
    );
  }

  Widget _buildContent() {
    if (_isLoading && _movements.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null && _movements.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('حدث خطأ: $_error'),
            ElevatedButton(
              onPressed: _refresh,
              child: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _refresh,
      child: ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.all(16),
        itemCount: _movements.length + (_hasMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == _movements.length) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: CircularProgressIndicator(),
              ),
            );
          }

          final movement = _movements[index];
          final type = movement['type'];
          final quantity = movement['quantity'];
          final itemName = movement['item']?['name'] ?? 'Unknown';
          final date = DateTime.parse(movement['created_at']);
          final formattedDate = DateFormat('yyyy-MM-dd HH:mm').format(date);

          // Construct description
          String description = '';
          if (type == 'out') {
            final dest = movement['destination'];
            if (dest != null) {
              // Try to guess type or use generic
              // Ideally backend sends 'destination_type' but we didn't eager load it maybe?
              // The controller uses `with(['destination'])`.
              // The `destination` object might have a `name`.
              description = 'إلى: ${dest['name'] ?? 'Unknown'}';
            }
          } else if (type == 'in') {
            description = 'شراء / توريد';
          }

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 2,
            child: InkWell(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (context) =>
                      MovementDetailsSheet(movement: movement),
                );
              },
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: _getTypeColor(
                        type,
                      ).withValues(alpha: 0.1),
                      child: Icon(
                        type == 'in'
                            ? Icons.arrow_downward
                            : Icons.arrow_upward,
                        color: _getTypeColor(type),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            itemName,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            description,
                            style: const TextStyle(fontSize: 13),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            formattedDate,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${quantity > 0 ? '+' : ''}$quantity',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: _getTypeColor(type),
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Icon(
                          Icons.info_outline,
                          size: 16,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
