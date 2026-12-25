import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:travluv/core/logging/log_redactor.dart';
import 'package:travluv/core/network/retry_policy.dart';
import 'package:travluv/core/security/auth_tokens.dart';

void main() {
  group('redaction', () {
    test('masks sensitive keys at any depth', () {
      final result = redact({
        'Authorization': 'Bearer abc',
        'body': {
          'items': [
            {'refresh_token': 'r', 'name': 'ok'},
          ],
        },
        'cardNumber': '4111',
        'email': 'a@b.c',
      });
      expect(result, {
        'Authorization': '***',
        'body': {
          'items': [
            {'refresh_token': '***', 'name': 'ok'},
          ],
        },
        'cardNumber': '***',
        'email': '***',
      });
    });

    test('masks credentials inside free text', () {
      final text = redactText('failed: Bearer a.b-c and eyJhbGci.eyJzdWIi.sig');
      expect(text, isNot(contains('a.b-c')));
      expect(text, isNot(contains('eyJ')));
    });

    test('tokens never print themselves', () {
      const tokens = AuthTokens(accessToken: 'aaa', refreshToken: 'rrr');
      expect('$tokens', isNot(anyOf(contains('aaa'), contains('rrr'))));
    });
  });

  group('retry policy', () {
    DioException error(String method, DioExceptionType type, [int? status]) {
      final request = RequestOptions(path: '/x', method: method);
      return DioException(
        requestOptions: request,
        type: type,
        response: status == null
            ? null
            : Response(requestOptions: request, statusCode: status),
      );
    }

    test('never repeats a write', () {
      for (final method in ['POST', 'PUT', 'PATCH', 'DELETE']) {
        for (final type in DioExceptionType.values) {
          expect(shouldRetry(error(method, type, 503)), isFalse);
        }
      }
    });

    test('repeats reads for transient problems only', () {
      expect(
        shouldRetry(error('GET', DioExceptionType.connectionError)),
        isTrue,
      );
      expect(
        shouldRetry(error('GET', DioExceptionType.badResponse, 503)),
        isTrue,
      );
      expect(
        shouldRetry(error('GET', DioExceptionType.badResponse, 404)),
        isFalse,
      );
      expect(
        shouldRetry(error('GET', DioExceptionType.badResponse, 401)),
        isFalse,
      );
      expect(shouldRetry(error('GET', DioExceptionType.cancel)), isFalse);
    });
  });
}
