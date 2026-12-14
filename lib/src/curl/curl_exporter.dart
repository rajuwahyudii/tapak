import 'dart:convert';

import 'package:dio/dio.dart' show FormData;

import '../model/http_transaction.dart';

/// Converts an [HttpTransaction] into a ready-to-run `curl` command.
///
/// ```dart
/// final cmd = CurlExporter.toCurl(transaction);
/// // curl -X POST 'https://api.example.com/login' \
/// //   -H 'Content-Type: application/json' \
/// //   --data-raw '{"user":"a"}'
/// ```
///
/// Values are single-quoted for POSIX shells (bash, zsh).
class CurlExporter {
  CurlExporter._();

  /// Header names masked when [toCurl] is called with `redactHeaders: true`.
  static const Set<String> defaultSensitiveHeaders = {
    'authorization',
    'proxy-authorization',
    'cookie',
    'set-cookie',
    'x-api-key',
  };

  /// Headers dropped because curl computes them itself and a stale value
  /// would break the request.
  static const Set<String> _skippedHeaders = {'content-length'};

  /// Builds the `curl` command for [tx].
  ///
  /// When [redactHeaders] is true, every header whose lowercase name is in
  /// [sensitiveHeaders] has its value replaced with `<redacted>` — use this
  /// before pasting the command somewhere public.
  static String toCurl(
    HttpTransaction tx, {
    bool redactHeaders = false,
    Set<String> sensitiveHeaders = defaultSensitiveHeaders,
  }) {
    final parts = <String>[];
    final method = tx.method.toUpperCase();
    final body = tx.requestBody;

    parts.add(method == 'GET' && body == null
        ? 'curl ${_quote(tx.uri.toString())}'
        : 'curl -X $method ${_quote(tx.uri.toString())}');

    final isMultipart = body is FormData;
    tx.requestHeaders.forEach((key, value) {
      final lower = key.toLowerCase();
      if (_skippedHeaders.contains(lower)) return;
      // curl generates its own multipart boundary; a captured one won't match.
      if (isMultipart && lower == 'content-type') return;
      final v = redactHeaders && sensitiveHeaders.contains(lower)
          ? '<redacted>'
          : _headerValue(value);
      parts.add('-H ${_quote('$key: $v')}');
    });

    if (body is FormData) {
      for (final field in body.fields) {
        parts.add('-F ${_quote('${field.key}=${field.value}')}');
      }
      for (final file in body.files) {
        final name = file.value.filename ?? 'file';
        parts.add('-F ${_quote('${file.key}=@$name')}');
      }
    } else {
      final data = _bodyString(body);
      if (data != null) parts.add('--data-raw ${_quote(data)}');
    }

    return parts.join(' \\\n  ');
  }

  static String _headerValue(dynamic value) =>
      value is List ? value.join(', ') : value.toString();

  static String? _bodyString(dynamic body) {
    if (body == null) return null;
    if (body is String) return body.isEmpty ? null : body;
    if (body is List<int>) {
      try {
        return utf8.decode(body);
      } catch (_) {
        return '<binary body: ${body.length} bytes>';
      }
    }
    if (body is Map || body is List) return jsonEncode(body);
    return body.toString();
  }

  /// POSIX single-quote: wrap in '…' and turn every ' into '\''.
  static String _quote(String s) => "'${s.replaceAll("'", r"'\''")}'";
}
