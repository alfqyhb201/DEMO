import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../core/constants/api_constants.dart';
import '../../../core/services/auth_service.dart';
import '../../tasks/domain/task_model.dart';
import '../../campaigns/domain/campaign_model.dart';

class AdminRepository {
  final AuthService _authService;
  final String _baseUrl = ApiConstants.baseUrl;

  AdminRepository(this._authService);

  Future<Map<String, String>> _getHeaders() async {
    final token = await _authService.getToken();
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  Future<Map<String, dynamic>> getDashboardStats() async {
    final headers = await _getHeaders();
    final response = await http.get(
      Uri.parse('$_baseUrl/admin/dashboard-stats'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load stats: ${response.body}');
    }
  }

  Future<List<Campaign>> getCampaigns({String? status}) async {
    final headers = await _getHeaders();
    final uri = Uri.parse(
      '$_baseUrl/admin/campaigns',
    ).replace(queryParameters: status != null ? {'status': status} : null);

    final response = await http.get(uri, headers: headers);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body)['data'] as List;
      return data.map((e) => Campaign.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load campaigns: ${response.body}');
    }
  }

  Future<List<Task>> getTasks({String? status, int? assigneeId}) async {
    final headers = await _getHeaders();
    final Map<String, dynamic> queryParams = {};
    if (status != null) queryParams['status'] = status;
    if (assigneeId != null) queryParams['assignee_id'] = assigneeId.toString();

    final uri = Uri.parse(
      '$_baseUrl/admin/tasks',
    ).replace(queryParameters: queryParams);

    final response = await http.get(uri, headers: headers);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body)['data'] as List;
      return data.map((e) => Task.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load tasks: ${response.body}');
    }
  }

  Future<List<Map<String, dynamic>>> getUsers({String? role}) async {
    final headers = await _getHeaders();
    final uri = Uri.parse(
      '$_baseUrl/admin/users',
    ).replace(queryParameters: role != null ? {'role': role} : null);

    final response = await http.get(uri, headers: headers);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body)['data'] as List;
      return List<Map<String, dynamic>>.from(data);
    } else {
      throw Exception('Failed to load users: ${response.body}');
    }
  }

  // --- Campaign Actions ---

  Future<void> deleteCampaign(int id) async {
    final headers = await _getHeaders();
    final response = await http.delete(
      Uri.parse('$_baseUrl/campaigns/$id'),
      headers: headers,
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to delete campaign: ${response.body}');
    }
  }

  Future<void> updateCampaignStatus(int id, String status) async {
    final headers = await _getHeaders();
    final response = await http.put(
      Uri.parse('$_baseUrl/campaigns/$id'),
      headers: headers,
      body: jsonEncode({'status': status}),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to update campaign status: ${response.body}');
    }
  }

  // --- Task Actions ---

  Future<void> deleteTask(int id) async {
    final headers = await _getHeaders();
    final response = await http.delete(
      Uri.parse('$_baseUrl/tasks/$id'),
      headers: headers,
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to delete task: ${response.body}');
    }
  }

  Future<void> updateTaskStatus(int id, String status) async {
    final headers = await _getHeaders();
    final response = await http.put(
      Uri.parse('$_baseUrl/tasks/$id'),
      headers: headers,
      body: jsonEncode({'status': status}),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to update task status: ${response.body}');
    }
  }

  // --- User Actions ---

  Future<void> deleteUser(int id) async {
    final headers = await _getHeaders();
    final response = await http.delete(
      Uri.parse('$_baseUrl/users/$id'),
      headers: headers,
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to delete user: ${response.body}');
    }
  }

  // --- Template Actions ---

  Future<List<Map<String, dynamic>>> getTemplates() async {
    final headers = await _getHeaders();
    final response = await http.get(
      Uri.parse('$_baseUrl/admin/templates'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body)['data'] as List;
      return List<Map<String, dynamic>>.from(data);
    } else {
      throw Exception('Failed to load templates: ${response.body}');
    }
  }

  Future<Map<String, dynamic>> getTemplate(int id) async {
    final headers = await _getHeaders();
    final response = await http.get(
      Uri.parse('$_baseUrl/admin/templates/$id'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body)['data'];
    } else {
      throw Exception('Failed to load template: ${response.body}');
    }
  }

  Future<void> createTemplate(Map<String, dynamic> data) async {
    final headers = await _getHeaders();
    final response = await http.post(
      Uri.parse('$_baseUrl/admin/templates'),
      headers: headers,
      body: jsonEncode(data),
    );

    if (response.statusCode != 201) {
      throw Exception('Failed to create template: ${response.body}');
    }
  }

  Future<void> updateTemplate(int id, Map<String, dynamic> data) async {
    final headers = await _getHeaders();
    final response = await http.put(
      Uri.parse('$_baseUrl/admin/templates/$id'),
      headers: headers,
      body: jsonEncode(data),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to update template: ${response.body}');
    }
  }

  Future<void> deleteTemplate(int id) async {
    final headers = await _getHeaders();
    final response = await http.delete(
      Uri.parse('$_baseUrl/admin/templates/$id'),
      headers: headers,
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to delete template: ${response.body}');
    }
  }

  // --- Objective Actions ---

  Future<void> createObjective(
    int templateId,
    Map<String, dynamic> data,
  ) async {
    final headers = await _getHeaders();
    final response = await http.post(
      Uri.parse('$_baseUrl/admin/templates/$templateId/objectives'),
      headers: headers,
      body: jsonEncode(data),
    );

    if (response.statusCode != 201) {
      throw Exception('Failed to create objective: ${response.body}');
    }
  }

  Future<void> updateObjective(
    int templateId,
    int objectiveId,
    Map<String, dynamic> data,
  ) async {
    final headers = await _getHeaders();
    final response = await http.put(
      Uri.parse(
        '$_baseUrl/admin/templates/$templateId/objectives/$objectiveId',
      ),
      headers: headers,
      body: jsonEncode(data),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to update objective: ${response.body}');
    }
  }

  Future<void> deleteObjective(int templateId, int objectiveId) async {
    final headers = await _getHeaders();
    final response = await http.delete(
      Uri.parse(
        '$_baseUrl/admin/templates/$templateId/objectives/$objectiveId',
      ),
      headers: headers,
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to delete objective: ${response.body}');
    }
  }
}
