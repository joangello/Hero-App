// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'dart:async';
import 'dart:io';

import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:network/network.dart';
import 'package:test/test.dart';

import 'interceptor_test.mocks.dart';

class _DummyRetrier extends RequestRetrier {}

class AuthorizationInterceptor implements RequestInterceptor {
  //#region RequestInterceptor

  /// Inspects and adapts the specified [HttpClientRequest] in some
  /// manner and returns the Result.
  ///
  /// - Parameter request: The original [HttpClientRequest] intercepted.
  /// - Returns: A [Future] with the intercepted [HttpClientRequest].
  @override
  Future<void> intercept(Request request) async {
    request.headers ??= HTTPHeaders();
    request.headers?.append(
      const HTTPHeader(name: HttpHeaders.contentTypeHeader, value: 'foo'),
    );
  }

  /// Determines whether the `Request` should be retried by calling
  /// the `completion` closure.
  ///
  /// This operation is fully asynchronous. Any amount of time can be taken to
  /// determine whether the request needs
  /// to be retried. The one requirement is that the completion closure is
  /// called to ensure the request is properly
  /// cleaned up after.
  @override
  Future<RetryResult> retry(
    Request request, {
    required ApiClient apiClient,
    required Exception error,
  }) async {
    return RetryResult.doNotRetry();
  }

  //#endregion
}

@GenerateMocks([RequestInterceptor])
void main() {
  group('InterceptorTests', () {
    test('Should be initialized', () {
      // Given, When
      final sut = Interceptor(interceptors: []);

      // Then,
      expect(sut, isNotNull);
      expect(sut, isA<Interceptor>());
    });

    test('Default initializer', () {
      // Given
      final sut = Interceptor(
        interceptors: [MockRequestInterceptor(), MockRequestInterceptor()],
      );

      // When, Then
      expect(sut.interceptors.length, equals(2));
    });

    test('From interceptor initializer', () {
      // Given, When
      final sut = Interceptor.fromInterceptor(MockRequestInterceptor());

      // Then
      expect(sut.interceptors.length, equals(1));
    });

    test('Composed interceptors', () {
      // Given, When
      final adapter = MockRequestInterceptor();
      final adapter1 = MockRequestInterceptor();
      final inner = Interceptor(interceptors: [adapter, adapter1]);
      final sut = Interceptor.fromInterceptor(inner);

      // Then
      expect(sut.interceptors.length, equals(1));
    });

    group('.intercept()', () {
      test('Should stop iterating through when interceptor fails', () async {
        // Given
        final firstInterceptor = MockRequestInterceptor();
        final failedInterceptor = MockRequestInterceptor();
        final lastInterceptor = MockRequestInterceptor();
        final request = Request(
          method: HTTPMethod.get,
          url: Uri.parse('https://httpbin.org/get'),
        );
        final sut = Interceptor(
          interceptors: [firstInterceptor, failedInterceptor, lastInterceptor],
        );

        // When
        when(
          firstInterceptor.intercept(request),
        ).thenAnswer((_) async => request);

        when(
          failedInterceptor.intercept(request),
        ).thenThrow(const RequestCancelledException());

        // Then
        verifyNever(lastInterceptor.intercept(request));
        expect(() => sut.intercept(request), isNotNull);
        expect(
          () => sut.intercept(request),
          throwsA(isA<RequestCancelledException>()),
        );
      });

      test('Should modify request', () async {
        // Given
        final sut = AuthorizationInterceptor();
        final request = Request(
          method: HTTPMethod.get,
          url: Uri.parse('https://httpbin.org/get'),
        );

        // When
        await sut.intercept(request);

        // Then
        expect(
          request.headers?.headerForKey(HttpHeaders.contentTypeHeader),
          equals('foo'),
        );
      });
    });

    group('.retry()', () {
      test(
        'Should call retry in all retriers when result is doNotRetry',
        () async {
          // Given
          const url = 'https://httpbin.org/get';
          final firstRetrier = MockRequestInterceptor();
          final secondRetrier = MockRequestInterceptor();
          final lastRetrier = MockRequestInterceptor();
          final request = Request(method: HTTPMethod.get, url: Uri.parse(url));
          final sut = Interceptor(
            retriers: [firstRetrier, secondRetrier, lastRetrier],
          );

          // When
          when(
            firstRetrier.retry(
              any,
              apiClient: anyNamed('apiClient'),
              error: anyNamed('error'),
            ),
          ).thenAnswer((_) async => RetryResult.doNotRetry());

          when(
            secondRetrier.retry(
              any,
              apiClient: anyNamed('apiClient'),
              error: anyNamed('error'),
            ),
          ).thenAnswer((_) async => RetryResult.doNotRetry());

          when(
            lastRetrier.retry(
              any,
              apiClient: anyNamed('apiClient'),
              error: anyNamed('error'),
            ),
          ).thenAnswer((_) async => RetryResult.doNotRetry());

          await sut.retry(
            request,
            apiClient: HTTPApiClient(url),
            error: const HttpException('failed'),
          );

          // Then
          verify(
            firstRetrier.retry(
              any,
              apiClient: anyNamed('apiClient'),
              error: anyNamed('error'),
            ),
          ).called(1);

          verify(
            secondRetrier.retry(
              any,
              apiClient: anyNamed('apiClient'),
              error: anyNamed('error'),
            ),
          ).called(1);

          verify(
            lastRetrier.retry(
              any,
              apiClient: anyNamed('apiClient'),
              error: anyNamed('error'),
            ),
          ).called(1);
        },
      );

      test(
        'Should stop iterating through on any retrier returns retry',
        () async {
          // Given
          const url = 'https://httpbin.org/get';
          final firstRetrier = MockRequestInterceptor();
          final secondRetrier = MockRequestInterceptor();
          final lastRetrier = MockRequestInterceptor();
          final request = Request(method: HTTPMethod.get, url: Uri.parse(url));
          final sut = Interceptor(
            retriers: [firstRetrier, secondRetrier, lastRetrier],
          );

          // When
          when(
            firstRetrier.retry(
              any,
              apiClient: anyNamed('apiClient'),
              error: anyNamed('error'),
            ),
          ).thenAnswer((_) async => RetryResult.retry());

          when(
            secondRetrier.retry(
              any,
              apiClient: anyNamed('apiClient'),
              error: anyNamed('error'),
            ),
          ).thenAnswer((_) async => RetryResult.doNotRetry());

          await sut.retry(
            request,
            apiClient: HTTPApiClient(url),
            error: const HttpException('failed'),
          );

          // Then
          verifyNever(
            secondRetrier.retry(
              any,
              apiClient: anyNamed('apiClient'),
              error: anyNamed('error'),
            ),
          );
          verifyNever(
            lastRetrier.retry(
              any,
              apiClient: anyNamed('apiClient'),
              error: anyNamed('error'),
            ),
          );
        },
      );
    });
  });

  group('RetrierTests', () {
    test('Should return do not retry by default', () async {
      // Given
      final sut = _DummyRetrier();

      // When
      final result = await sut.retry(
        DataRequest(
          method: HTTPMethod.get,
          url: Uri.parse('http://httpbin.org'),
        ),
        apiClient: HTTPApiClient('http://httpbin.org'),
        error: const HttpException('message'),
      );

      // Then
      expect(result.type, RetryResultType.doNotRetry);
    });
  });
}
