import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_logger.dart';

class ApiClient {
  ApiClient({http.Client? client, String? baseUrl})
      : _client = client ?? http.Client(),
        baseUrl = baseUrl ?? '';

  final http.Client _client;
  final String baseUrl;

  static const Duration _timeout = Duration(seconds: 60);

  Future<http.Response> post(
    String path, {
    Map<String, String>? headers,
    Object? body,
    Map<String, dynamic>? queryParameters,
    Duration? timeout,
  }) {
    return _send(
      'POST',
      path,
      headers: headers,
      body: body,
      queryParameters: queryParameters,
      timeout: timeout,
    );
  }

  Future<http.Response> get(
    String path, {
    Map<String, String>? headers,
    Map<String, dynamic>? queryParameters,
    Duration? timeout,
  }) {
    return _send(
      'GET',
      path,
      headers: headers,
      queryParameters: queryParameters,
      timeout: timeout,
    );
  }

  Future<http.Response> put(
    String path, {
    Map<String, String>? headers,
    Object? body,
    Map<String, dynamic>? queryParameters,
    Duration? timeout,
  }) {
    return _send(
      'PUT',
      path,
      headers: headers,
      body: body,
      queryParameters: queryParameters,
      timeout: timeout,
    );
  }

  Future<http.Response> patch(
    String path, {
    Map<String, String>? headers,
    Object? body,
    Map<String, dynamic>? queryParameters,
    Duration? timeout,
  }) {
    return _send(
      'PATCH',
      path,
      headers: headers,
      body: body,
      queryParameters: queryParameters,
      timeout: timeout,
    );
  }

  Future<http.Response> delete(
    String path, {
    Map<String, String>? headers,
    Object? body,
    Map<String, dynamic>? queryParameters,
    Duration? timeout,
  }) {
    return _send(
      'DELETE',
      path,
      headers: headers,
      body: body,
      queryParameters: queryParameters,
      timeout: timeout,
    );
  }

  Future<http.Response> _send(
    String method,
    String path, {
    Map<String, String>? headers,
    Object? body,
    Map<String, dynamic>? queryParameters,
    Duration? timeout,
  }) async {
    final id = ApiLogger.nextId();
    final url = _buildUri(path, queryParameters);

    String? bodyString;
    if (body != null) {
      bodyString = body is String ? body : jsonEncode(body);
    }

    final requestHeaders = <String, String>{
      'accept': '*/*',
      if (bodyString != null) 'Content-Type': 'application/json',
      ...?headers,
    };

    await ApiLogger.logRequest(
      id: id,
      method: method,
      url: url.toString(),
      headers: requestHeaders,
      body: bodyString,
    );

    final stopwatch = Stopwatch()..start();

    try {
      final request = http.Request(method, url);
      request.headers.addAll(requestHeaders);
      if (bodyString != null) {
        request.body = bodyString;
      }
      final streamed = await _client.send(request).timeout(timeout ?? _timeout);
      final response = await http.Response.fromStream(streamed);
      stopwatch.stop();

      await ApiLogger.logResponse(
        id: id,
        statusCode: response.statusCode,
        reasonPhrase: response.reasonPhrase,
        headers: response.headers,
        body: response.body,
        durationMs: stopwatch.elapsedMilliseconds,
      );

      return response;
    } catch (e, stack) {
      stopwatch.stop();
      await ApiLogger.logError(
        id: id,
        method: method,
        url: url.toString(),
        error: e,
        stackTrace: stack,
        durationMs: stopwatch.elapsedMilliseconds,
      );
      rethrow;
    }
  }

  Uri _buildUri(String path, Map<String, dynamic>? queryParameters) {
    final fullPath = path.startsWith('http') ? path : '$baseUrl$path';
    final uri = Uri.parse(fullPath);
    if (queryParameters == null || queryParameters.isEmpty) {
      return uri;
    }
    return uri.replace(
      queryParameters: {
        ...uri.queryParameters,
        ...queryParameters.map((k, v) => MapEntry(k, v.toString())),
      },
    );
  }
}
