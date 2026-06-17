import 'package:base/core/network/interceptors/auth_interceptor.dart';
import 'package:base/core/storage/secure_storage_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockSecureStorageService extends Mock implements SecureStorageService {}

class MockErrorHandler extends Mock implements ErrorInterceptorHandler {}

void main() {
  late MockSecureStorageService storage;
  late Dio refreshClient;
  late AuthInterceptor interceptor;

  setUpAll(() {
    registerFallbackValue(
      DioException(requestOptions: RequestOptions(path: '/')),
    );
  });

  setUp(() {
    storage = MockSecureStorageService();
    refreshClient = Dio(BaseOptions(baseUrl: 'https://api.example.com'));
    interceptor = AuthInterceptor(
      secureStorage: storage,
      refreshClient: refreshClient,
    );
  });

  group('onRequest', () {
    test('adds the bearer token when one is stored', () async {
      when(() => storage.readAccessToken()).thenAnswer((_) async => 'abc123');
      final options = RequestOptions(path: '/anything');

      await interceptor.onRequest(options, RequestInterceptorHandler());

      expect(options.headers['Authorization'], 'Bearer abc123');
    });

    test('leaves headers untouched when no token is stored', () async {
      when(() => storage.readAccessToken()).thenAnswer((_) async => null);
      final options = RequestOptions(path: '/anything');

      await interceptor.onRequest(options, RequestInterceptorHandler());

      expect(options.headers.containsKey('Authorization'), isFalse);
    });
  });

  group('onError', () {
    test('forwards non-401 errors without attempting a refresh', () async {
      final error = DioException(
        requestOptions: RequestOptions(path: '/anything'),
        response: Response(
          requestOptions: RequestOptions(path: '/anything'),
          statusCode: 500,
        ),
      );
      final handler = MockErrorHandler();
      when(() => handler.next(any())).thenReturn(null);

      await interceptor.onError(error, handler);

      verify(() => handler.next(error)).called(1);
      verifyNever(() => storage.readRefreshToken());
    });
  });
}
