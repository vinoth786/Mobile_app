import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:travluv/core/errors/app_failure.dart';
import 'package:travluv/core/errors/failure_mapper.dart';

final _request = RequestOptions(path: '/x');

AppFailure _status(int status, [Object? body]) => mapToFailure(
  DioException.badResponse(
    statusCode: status,
    requestOptions: _request,
    response: Response<dynamic>(
      requestOptions: _request,
      statusCode: status,
      data: body,
    ),
  ),
);

void main() {
  test('maps every documented status', () {
    expect(_status(401), isA<UnauthorizedFailure>());
    expect(_status(403), isA<ForbiddenFailure>());
    expect(_status(404), isA<NotFoundFailure>());
    expect(_status(410), isA<NotFoundFailure>());
    expect(_status(413), isA<FileTooLargeFailure>());
    expect(_status(500), isA<ServerFailure>());
    expect(_status(503), isA<ServerFailure>());
  });

  test('keeps the error code and the field errors', () {
    expect(
      _status(409, {
        'error': {'code': 'slot_taken'},
      }),
      const AppFailure.conflict(code: 'slot_taken'),
    );
    expect(
      _status(422, {
        'error': {
          'code': 'invalid',
          'fields': {'name': 'required'},
        },
      }),
      const AppFailure.validation(
        code: 'invalid',
        fields: {'name': 'required'},
      ),
    );
  });

  test('survives a body that is not JSON, such as a proxy error page', () {
    expect(_status(502, '<html>Bad gateway</html>'), isA<ServerFailure>());
    expect(_status(422, ['odd']), isA<ValidationFailure>());
  });

  test('separates timeout, offline, cancel and certificate problems', () {
    AppFailure of(DioExceptionType type) =>
        mapToFailure(DioException(requestOptions: _request, type: type));
    expect(of(DioExceptionType.connectionTimeout), isA<TimeoutFailure>());
    expect(of(DioExceptionType.receiveTimeout), isA<TimeoutFailure>());
    expect(of(DioExceptionType.connectionError), isA<OfflineFailure>());
    expect(of(DioExceptionType.cancel), isA<CancelledFailure>());
    expect(of(DioExceptionType.badCertificate), isA<UnexpectedFailure>());
  });
}
