import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'api_client.dart';
import 'api_logger.dart';

class ApiException implements Exception {
  ApiException(this.message, {this.statusCode, this.code});

  final String message;
  final int? statusCode;
  final int? code;

  @override
  String toString() {
    if (statusCode != null) {
      return '$message (HTTP $statusCode)';
    }
    return message;
  }
}

class ApiService {
  ApiService._();

  static const String baseUrl =
      'https://one-love-international-club-backend-production.up.railway.app/api/v1';

  static final ApiClient _client = ApiClient(baseUrl: baseUrl);

  static Future<Map<String, dynamic>> register(
    Map<String, dynamic> payload,
  ) async {
    final response = await _client.post(
      '/auth/register',
      body: payload,
      timeout: const Duration(minutes: 10),
    );
    final data = _decode(response);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return data;
    }
    throw ApiException(
      data['message'] ?? 'Registration failed',
      statusCode: response.statusCode,
      code: data['code'] as int?,
    );
  }

  static Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await _client.post(
      '/auth/login',
      body: {'email': email, 'password': password},
    );
    final data = _decode(response);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      final prefs = await SharedPreferences.getInstance();
      final responseData = data['data'] is Map<String, dynamic>
          ? data['data'] as Map<String, dynamic>
          : <String, dynamic>{};
      await prefs.setString(
        'accessToken',
        responseData['accessToken']?.toString() ?? '',
      );
      await prefs.setString(
        'refreshToken',
        responseData['refreshToken']?.toString() ?? '',
      );
      return data;
    }
    throw ApiException(
      data['message'] ?? 'Login failed',
      statusCode: response.statusCode,
      code: data['code'] as int?,
    );
  }

  static Map<String, dynamic> _decode(http.Response response) {
    if (response.body.trim().isEmpty) {
      return <String, dynamic>{};
    }
    try {
      final decoded = jsonDecode(response.body);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
      return <String, dynamic>{'data': decoded};
    } catch (_) {
      return <String, dynamic>{'message': response.body};
    }
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('accessToken');
  }

  static Future<String?> getRefreshToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('refreshToken');
  }

  static Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('accessToken');
    await prefs.remove('refreshToken');
  }

  static ApiClient get client => _client;

  static Future<String?> getLogFilePath() => ApiLogger.getLogFilePath();

  static Future<List<String>> getRecentLogs({int tail = 200}) =>
      ApiLogger.getRecentLogs(tail: tail);

  static void setLogConsoleEnabled(bool enabled) {
    ApiLogger.setConsoleEnabled(enabled);
  }
}
