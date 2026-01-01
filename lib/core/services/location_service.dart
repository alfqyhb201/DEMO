import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../services/auth_service.dart';
import '../constants/api_constants.dart';

final locationServiceProvider = Provider<LocationService>((ref) {
  return LocationService(ref.read(authServiceProvider));
});

final governoratesProvider = FutureProvider<List<Governorate>>((ref) async {
  return ref.read(locationServiceProvider).getGovernorates();
});

class LocationService {
  final AuthService _authService;
  static const String _baseUrl = ApiConstants.baseUrl;

  LocationService(this._authService);

  Future<List<Governorate>> getGovernorates() async {
    final token = await _authService.getToken();
    final url = Uri.parse('$_baseUrl/governorates');

    try {
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((e) => Governorate.fromJson(e)).toList();
      } else {
        throw Exception('Failed to load governorates: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load governorates: $e');
    }
  }
}

class Governorate {
  final int id;
  final String nameAr;
  final String nameEn;
  final String? code;

  Governorate({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    this.code,
  });

  factory Governorate.fromJson(Map<String, dynamic> json) {
    return Governorate(
      id: json['id'],
      nameAr: json['name_ar'],
      nameEn: json['name_en'],
      code: json['code'],
    );
  }
}
