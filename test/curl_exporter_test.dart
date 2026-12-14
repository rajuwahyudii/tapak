import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tapak/tapak.dart';

HttpTransaction _tx({
  String method = 'GET',
  Map<String, dynamic> headers = const {},
  dynamic body,
}) =>
    HttpTransaction(
      id: 'c',
      method: method,
      uri: Uri.parse('https://example.com/api?q=1&x=2'),
      requestHeaders: headers,
      requestBody: body,
      requestTime: DateTime.now(),
    );

void main() {
  group('CurlExporter', () {
    test('simple GET has no -X flag', () {
      expect(
          CurlExporter.toCurl(_tx()), "curl 'https://example.com/api?q=1&x=2'");
    });

    test('POST with headers and JSON map body', () {
      final cmd = CurlExporter.toCurl(_tx(
        method: 'post',
        headers: {'Content-Type': 'application/json', 'Content-Length': 12},
        body: {'name': "O'Brien"},
      ));
      expect(cmd, startsWith("curl -X POST 'https://example.com/api?q=1&x=2'"));
      expect(cmd, contains("-H 'Content-Type: application/json'"));
      expect(cmd, isNot(contains('Content-Length')));
      expect(cmd, contains(r"""--data-raw '{"name":"O'\''Brien"}'"""));
    });

    test('list header values are joined', () {
      final cmd = CurlExporter.toCurl(_tx(headers: {
        'Accept': ['a', 'b'],
      }));
      expect(cmd, contains("-H 'Accept: a, b'"));
    });

    test('redacts sensitive headers when asked', () {
      final tx = _tx(headers: {'Authorization': 'Bearer secret'});
      expect(CurlExporter.toCurl(tx), contains('Bearer secret'));
      final redacted = CurlExporter.toCurl(tx, redactHeaders: true);
      expect(redacted, contains("-H 'Authorization: <redacted>'"));
      expect(redacted, isNot(contains('secret')));
    });

    test('byte body is UTF-8 decoded', () {
      final cmd =
          CurlExporter.toCurl(_tx(method: 'PUT', body: utf8.encode('hello')));
      expect(cmd, contains("--data-raw 'hello'"));
    });

    test('Dio FormData becomes -F fields and drops content-type', () {
      final form = FormData.fromMap({
        'title': 'hi',
        'file': MultipartFile.fromString('x', filename: 'a.txt'),
      });
      final cmd = CurlExporter.toCurl(_tx(
        method: 'POST',
        headers: {'content-type': 'multipart/form-data; boundary=abc'},
        body: form,
      ));
      expect(cmd, contains("-F 'title=hi'"));
      expect(cmd, contains("-F 'file=@a.txt'"));
      expect(cmd, isNot(contains('boundary')));
    });
  });
}
