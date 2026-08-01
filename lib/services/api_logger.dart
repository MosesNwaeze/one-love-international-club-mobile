import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

class ApiLogger {
  ApiLogger._();

  static int _idCounter = 0;
  static File? _logFile;
  static String? _logFileDate;
  static bool _consoleEnabled = true;

  static const List<String> _sensitiveKeys = [
    'password',
    'newpassword',
    'currentpassword',
    'confirmpassword',
    'accessToken',
    'accesstoken',
    'refreshToken',
    'refreshtoken',
    'token',
    'authorization',
    'x-api-key',
    'secret',
    'clientsecret',
  ];

  static void setConsoleEnabled(bool enabled) {
    _consoleEnabled = enabled;
  }

  static String nextId() {
    _idCounter++;
    final ms = DateTime.now().millisecondsSinceEpoch;
    return 'REQ-$ms-${_idCounter.toString().padLeft(3, '0')}';
  }

  static Future<void> logRequest({
    required String id,
    required String method,
    required String url,
    Map<String, String>? headers,
    String? body,
  }) async {
    final buffer = StringBuffer()
      ..writeln('┌────────────────────────────────────────────────────────────')
      ..writeln('│ [${_now()}] ► API REQUEST  $id')

      ..writeln('├────────────────────────────────────────────────────────────')
      ..writeln('│ METHOD : $method')
      ..writeln('│ URL    : $url')
      ..writeln('│ HEADERS:')
      ..write(_formatHeaders(headers ?? {}))
      ..writeln('│ BODY   :')
      ..write(_formatBody(body))
      ..writeln('└────────────────────────────────────────────────────────────');
    await _emit(buffer.toString());
  }

  static Future<void> logResponse({
    required String id,
    required int statusCode,
    String? reasonPhrase,
    Map<String, String>? headers,
    String? body,
    int? durationMs,
  }) async {
    final ok = statusCode >= 200 && statusCode < 300;
    final marker = ok ? '✓' : '✗';
    final buffer = StringBuffer()
      ..writeln('┌────────────────────────────────────────────────────────────')
      ..writeln('│ [${_now()}] $marker API RESPONSE  $id'
          '  (${durationMs ?? 0}ms)')
      ..writeln('├────────────────────────────────────────────────────────────')
      ..writeln('│ STATUS : $statusCode ${reasonPhrase ?? ''}'
          '  [${ok ? 'SUCCESS' : 'ERROR'}]')
      ..writeln('│ HEADERS:')
      ..write(_formatHeaders(headers ?? {}))
      ..writeln('│ BODY   :')
      ..write(_formatBody(body))
      ..writeln('└────────────────────────────────────────────────────────────');
    await _emit(buffer.toString());
  }

  static Future<void> logError({
    required String id,
    required String method,
    required String url,
    required Object error,
    StackTrace? stackTrace,
    int? durationMs,
  }) async {
    final buffer = StringBuffer()
      ..writeln('┌────────────────────────────────────────────────────────────')
      ..writeln('│ [${_now()}] ✗ API ERROR  $id')
      ..writeln('├────────────────────────────────────────────────────────────')
      ..writeln('│ METHOD : $method')
      ..writeln('│ URL    : $url')
      ..writeln('│ ERROR  : $error')
      ..writeln('│ DURATION: ${durationMs ?? 0}ms')
      ..writeln('│ STACK  :')
      ..writeln(_indent(stackTrace?.toString() ?? '(none)', '│ '))
      ..writeln('└────────────────────────────────────────────────────────────');
    await _emit(buffer.toString());
  }

  static Future<void> logInfo(String message) async {
    final buffer = StringBuffer()
      ..writeln('┌────────────────────────────────────────────────────────────')
      ..writeln('│ [${_now()}] ℹ $message')
      ..writeln('└────────────────────────────────────────────────────────────');
    await _emit(buffer.toString());
  }

  static String _formatHeaders(Map<String, String> headers) {
    if (headers.isEmpty) return '│   (none)\n';
    final buffer = StringBuffer();
    headers.forEach((key, value) {
      buffer.writeln('│   $key: ${_redactHeader(key, value)}');
    });
    return buffer.toString();
  }

  static String _redactHeader(String key, String value) {
    final lower = key.toLowerCase();
    if (_sensitiveKeys.contains(lower)) {
      return '***REDACTED***';
    }
    return value;
  }

  static String _formatBody(String? body) {
    if (body == null || body.trim().isEmpty) {
      return '│   (no body)\n';
    }
    final pretty = _prettyPrint(body);
    return _indent(pretty, '│   ');
  }

  static String _prettyPrint(String body) {
    try {
      final decoded = jsonDecode(body);
      return const JsonEncoder.withIndent('  ').convert(_redactValue(decoded));
    } catch (_) {
      return body;
    }
  }

  static dynamic _redactValue(dynamic value) {
    if (value is Map) {
      final result = <String, dynamic>{};
      value.forEach((key, val) {
        final lower = key.toString().toLowerCase();
        if (_sensitiveKeys.contains(lower)) {
          result[key.toString()] = val == null ? null : '***REDACTED***';
        } else {
          result[key.toString()] = _redactValue(val);
        }
      });
      return result;
    } else if (value is List) {
      return value.map(_redactValue).toList();
    }
    return value;
  }

  static String _indent(String text, String prefix) {
    return text.split('\n').map((line) => '$prefix$line\n').join();
  }

  static String _now() {
    final now = DateTime.now();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${now.year}-${two(now.month)}-${two(now.day)} '
        '${two(now.hour)}:${two(now.minute)}:${two(now.second)}.'
        '${now.millisecond.toString().padLeft(3, '0')}';
  }

  static Future<void> _emit(String log) async {
    if (_consoleEnabled) {
      _printChunked(log);
    }
    await _appendToFile(log);
  }

  static void _printChunked(String text) {
    const chunkSize = 800;
    for (var i = 0; i < text.length; i += chunkSize) {
      final end = (i + chunkSize).clamp(0, text.length);
      debugPrint(text.substring(i, end));
    }
  }

  static Future<void> _appendToFile(String log) async {
    try {
      final file = await _getLogFile();
      final sink = file.openSync(mode: FileMode.append);
      sink.writeStringSync('$log\n');
      sink.closeSync();
    } catch (e) {
      debugPrint('ApiLogger file write failed: $e');
    }
  }

  static Future<File> _getLogFile() async {
    final now = DateTime.now();
    final date = '${now.year.toString().padLeft(4, '0')}'
        '${now.month.toString().padLeft(2, '0')}'
        '${now.day.toString().padLeft(2, '0')}';
    if (_logFile != null && _logFileDate == date) {
      return _logFile!;
    }
    final dir = await getApplicationDocumentsDirectory();
    final logDir = Directory('${dir.path}/api_logs');
    if (!await logDir.exists()) {
      await logDir.create(recursive: true);
    }
    _logFile = File('${logDir.path}/api_$date.log');
    _logFileDate = date;
    return _logFile!;
  }

  static Future<String?> getLogFilePath() async {
    try {
      final file = await _getLogFile();
      return file.path;
    } catch (e) {
      debugPrint('ApiLogger getLogFilePath failed: $e');
      return null;
    }
  }

  static Future<List<String>> getRecentLogs({int tail = 200}) async {
    try {
      final file = await _getLogFile();
      if (!await file.exists()) return const [];
      final content = await file.readAsString();
      final lines = content.split('\n').where((l) => l.trim().isNotEmpty).toList();
      final start = lines.length > tail ? lines.length - tail : 0;
      return lines.sublist(start);
    } catch (e) {
      debugPrint('ApiLogger getRecentLogs failed: $e');
      return const [];
    }
  }
}
