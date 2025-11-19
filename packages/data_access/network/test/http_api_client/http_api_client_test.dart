// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart' as dio;
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:network/network.dart';
import 'package:test/test.dart';
import '../mocks/mocks.dart';

import 'http_api_client_test.mocks.dart';

class _RequestRetrier extends RequestRetrier {
  bool isRetryInvoked = false;

  /// Determines whether the `Request` should be retried by calling
  /// the `completion` closure.
  ///
  /// This operation is fully asynchronous. Any amount of time can be taken
  /// to determine whether the request needs to be retried. The one requirement
  /// is that the completion closure is called to ensure the request is properly
  /// cleaned up after.
  @override
  Future<RetryResult> retry(
    /// The request to be retried.
    Request request, {

    /// The [ApiClient] class that is the owner of the [Request].
    required ApiClient apiClient,

    /// The error that made the [Request] to fail.
    required Exception error,
  }) async {
    isRetryInvoked = true;
    return RetryResult.doNotRetry(error: const HttpException('message'));
  }
}

@GenerateMocks([Encoder, Request, RequestInterceptor, dio.Dio, dio.Response])
void main() {
  group('HTTPApiClientTests', () {
    late MockDio client;
    late MockRequestInterceptor interceptor;
    late MockEncoder encoder;
    late MockResponse response;
    late String uri;

    setUp(() {
      client = MockDio();
      encoder = MockEncoder();
      interceptor = MockRequestInterceptor();
      response = MockResponse();
      uri = 'https://httpbin.org';

      when(client.options).thenReturn(dio.BaseOptions());
    });

    test('Should be initialized', () {
      // Given
      final sut = HTTPApiClient(uri);

      // When, Then
      expect(sut, isNotNull);
      expect(sut.baseUrl, equals(uri));
    });

    group('.delete()', () {
      test('Should apply correct parameters', () async {
        // Given
        final sut = HTTPApiClient(uri);
        final headers = HTTPHeaders.defaultHeaders()
          ..append(HTTPHeader.authorization('foo'));

        // When
        final request = await sut.delete('delete', headers: headers);

        // Then
        expect(request.headers, equals(headers));
        expect(request.method, equals(HTTPMethod.delete));
        expect(request.url.path, equals('/delete'));
      });

      test('Should combine connection headers and request headers', () async {
        // Given
        final header = HTTPHeader.authorization('foo');
        final header1 = HTTPHeader.contentType('value');
        final sut = HTTPApiClient(uri)..setHeader(header);

        // When
        final request = await sut.delete(
          'delete',
          headers: HTTPHeaders(array: [header1]),
        );

        // Then
        expect(request.headers?.headerForKey('Authorization'), equals('foo'));
        expect(request.headers?.headerForKey('Content-Type'), equals('value'));
      });

      test('Should call didCreateRequest()', () async {
        // Given
        final sut = HTTPApiClient(uri);

        // When
        final request = await sut.delete('delete');
        await Future.delayed(const Duration(seconds: 1), () => {});

        // Then
        expect(request.isReady, true);
      });

      test('Verify correct params of encode', () async {
        // Given
        final header = HTTPHeader.authorization('foo');
        final header1 = HTTPHeader.contentType('value');
        final parameters = {'foo': 'value', 'bar': 'val'};
        final headers = HTTPHeaders(array: [header, header1]);
        final sut = HTTPApiClient(uri, interceptor: Interceptor());

        // When
        when(
          encoder.encode(any, parameters: anyNamed('parameters')),
        ).thenAnswer((_) async => {});

        await sut.delete(
          'delete',
          encoder: encoder,
          headers: headers,
          parameters: parameters,
          interceptor: Interceptor(),
        );

        await Future.delayed(const Duration(seconds: 1), () => {});

        final captured = verify(
          encoder.encode(captureAny, parameters: captureAnyNamed('parameters')),
        ).captured;

        // Then
        expect(captured[1], equals(parameters));
        expect(
          (captured[0] as Request).headers,
          equals(HTTPHeaders.defaultHeaders() + headers),
        );
      });

      test('Shoul fail on ConnectionError', () async {
        // Given
        final sut = HTTPApiClient.manager(client: client);

        // When
        when(client.delete(any)).thenAnswer((_) async => response);
        when(
          encoder.encode(any, parameters: null),
        ).thenThrow(const ConnectionException());

        final request = await sut.delete('delete', encoder: encoder);

        await Future.delayed(const Duration(seconds: 1), () {});

        // Then
        expect(request.error, isA<ConnectionException>());
        expect(request.state, equals(RequestState.finished));
      });

      test('Shoul fail on CreateURLRequestFailed', () async {
        // Given
        final sut = HTTPApiClient.manager(client: client);

        // When
        when(client.delete(any)).thenAnswer((_) async => response);
        when(
          encoder.encode(any, parameters: null),
        ).thenThrow(const HttpException('fail'));

        final request = await sut.delete('delete', encoder: encoder);

        await Future.delayed(const Duration(seconds: 1), () {});

        // Then
        expect(request.error, isA<CreateURLRequestException>());
        expect(request.state, equals(RequestState.finished));
      });

      test('Intercept should be called', () async {
        // Given
        final sut = HTTPApiClient.manager(
          client: client,
          interceptor: Interceptor(),
        );

        // When
        when(interceptor.intercept(any)).thenAnswer((_) async => {});
        when(
          encoder.encode(any, parameters: anyNamed('parameters')),
        ).thenAnswer((_) async => {});

        await sut.delete('delete', encoder: encoder, interceptor: interceptor);

        // Then
        verify(interceptor.intercept(any)).called(1);
      });

      test(
        'Should reuse the ongoing request for identical concurrent requests',
        () async {
          // Given
          final sut = HTTPApiClient.manager(client: client);
          final clientResponse = dio.Response<Uint8List>(
            data: Uint8List(10),
            statusCode: 200,
            requestOptions: dio.RequestOptions(
              method: HTTPMethod.delete.rawValue,
            ),
          );

          // When
          when(
            client.requestUri<Uint8List>(
              any,
              data: anyNamed('data'),
              options: anyNamed('options'),
            ),
          ).thenAnswer((_) async => clientResponse);

          final firstRequest = await sut.delete('/path/request/1');
          final secondRequest = await sut.delete('/path/request/1');

          // Then
          expect(
            identical(firstRequest, secondRequest),
            isTrue,
            reason:
                'The same request should subscribe to the ongoing request '
                'to avoid redundant network calls.',
          );
          verify(
            client.requestUri(
              any,
              data: anyNamed('data'),
              options: anyNamed('options'),
            ),
          ).called(1);
        },
      );

      test('Ensures that when a request fails, a subsequent identical request '
          'does not reuse the failed requests response but instead creates '
          'a new request, demonstrating proper cache invalidation.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final failingResponseSerializer = MockSerializer(Exception());
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(
            method: HTTPMethod.delete.rawValue,
          ),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenThrow(const ConnectionException());

        final firstRequest = await sut.delete('/path/request/1');

        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final secondRequest = await sut.delete('/path/request/1');

        final firstResponse = await firstRequest.serializedResponse(
          failingResponseSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.isFailure, isTrue);
        expect(firstResponse.result.failure, isA<CreateURLRequestException>());
        expect(secondResponse.result.isFailure, isFalse);
        expect(secondResponse.result.failure, isNull);
        expect(secondResponse.result.success, equals('data'));
        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });

      test('A new request should be made upon cache invalidation, and the '
          'previous request should not be reused.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(
            method: HTTPMethod.delete.rawValue,
          ),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.delete('/path/request/1');
        await firstRequest.serializedResponse(successfulDataSerializer);

        final secondRequest = await sut.delete('/path/request/1');
        await secondRequest.serializedResponse(successfulDataSerializer);

        // Then
        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });

      test('Verifies that the serialized response is properly '
          'reused when a cached request is served, ensuring both '
          'serialization consistency and efficiency.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(
            method: HTTPMethod.delete.rawValue,
          ),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.delete('/path/request/1');
        final secondRequest = await sut.delete('/path/request/1');

        final firstResponse = await firstRequest.serializedResponse(
          successfulDataSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.success, equals('data'));
        expect(secondResponse.result.success, equals('data'));

        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(1);
      });

      test('Verifies that network requests with varying parameters '
          'are not incorrectly cached and reused, ensuring each '
          'request receives the appropriate unique response.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(
            method: HTTPMethod.delete.rawValue,
          ),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.delete(
          '/path/request/1',
          parameters: {'foo': 'bar'},
        );
        final secondRequest = await sut.delete(
          '/path/request/1',
          parameters: {'baz': 'qux'},
        );

        final firstResponse = await firstRequest.serializedResponse(
          successfulDataSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.success, equals('data'));
        expect(secondResponse.result.success, equals('data'));

        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });

      test('Verifies that network requests with varying headers '
          'are not incorrectly cached and reused, ensuring each '
          'request receives the appropriate unique response.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(
            method: HTTPMethod.delete.rawValue,
          ),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.delete(
          '/path/request/1',
          headers: HTTPHeaders.fromDictionary(const {'X-Header': 'foo'}),
        );
        final secondRequest = await sut.delete(
          '/path/request/1',
          headers: HTTPHeaders.fromDictionary(const {'X-Header': 'baz'}),
        );

        final firstResponse = await firstRequest.serializedResponse(
          successfulDataSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.success, equals('data'));
        expect(secondResponse.result.success, equals('data'));

        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });

      test('Verifies that network requests with varying encoders '
          'are not incorrectly cached and reused, ensuring each '
          'request receives the appropriate unique response.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(
            method: HTTPMethod.delete.rawValue,
          ),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.delete(
          '/path/request',
          parameters: {'foo': 'bar'},
          encoder: URLParameterEncoder(),
        );
        final secondRequest = await sut.delete(
          '/path/request',
          parameters: {'baz': 'qux'},
          encoder: JSONParameterEncoder(),
        );

        final firstResponse = await firstRequest.serializedResponse(
          successfulDataSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.success, equals('data'));
        expect(secondResponse.result.success, equals('data'));

        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });

      test('Should handle ConnectionException when encoding fails', () async {
        // Given
        final sut = HTTPApiClient.manager(client: client);
        const expectedError = ConnectionException();

        // When
        when(client.delete(any)).thenAnswer((_) async => response);
        when(encoder.encode(any, parameters: null)).thenThrow(expectedError);

        final request = await sut.delete('delete', encoder: encoder);

        // Then
        expect(request.error, equals(expectedError));
        expect(request.state, equals(RequestState.finished));
        expect(request.isReady, isFalse);
        verifyNever(client.delete(any));
      });
    });

    group('.get()', () {
      test('Should apply correct parameters', () async {
        // Given
        final sut = HTTPApiClient(uri);
        final headers = HTTPHeaders.defaultHeaders()
          ..append(HTTPHeader.authorization('foo'));

        // When
        final request = await sut.get('get', headers: headers);

        // Then
        expect(request.headers, equals(headers));
        expect(request.method, equals(HTTPMethod.get));
        expect(request.url, equals(Uri.parse('$uri/get')));
      });

      test('Should combine headers', () async {
        // Given
        final header = HTTPHeader.accept('foo');
        final header1 = HTTPHeader.contentType('value');
        final sut = HTTPApiClient(uri)..setHeader(header);

        // When
        final request = await sut.get(
          'get',
          headers: HTTPHeaders(array: [header1]),
        );

        // Then
        expect(request.headers?.headerForKey('Accept'), equals('foo'));

        expect(request.headers?.headerForKey('Content-Type'), equals('value'));
      });

      test('Should call .didCreateRequest()', () async {
        // Given
        final sut = HTTPApiClient(uri);

        // When
        final request = await sut.get('get');
        await Future.delayed(const Duration(seconds: 1), () => {});

        // Then
        expect(request.isReady, true);
      });

      test('Verify params of encode', () async {
        // Given
        final header = HTTPHeader.authorization('foo');
        final header1 = HTTPHeader.contentType('value');
        final headers = HTTPHeaders(array: [header, header1]);
        final parameters = {'foo': 'value', 'bar': 'val'};
        final sut = HTTPApiClient(uri);

        // When
        when(
          encoder.encode(any, parameters: anyNamed('parameters')),
        ).thenAnswer((_) async => {});

        await sut.get(
          'get',
          encoder: encoder,
          parameters: parameters,
          headers: headers,
        );

        await Future.delayed(const Duration(seconds: 1), () => {});

        final captured = verify(
          encoder.encode(captureAny, parameters: captureAnyNamed('parameters')),
        ).captured;

        // Then
        expect(captured[1], equals(parameters));
        expect(
          (captured[0] as Request).headers,
          equals(HTTPHeaders.defaultHeaders() + headers),
        );
      });

      test('Should fail on ConnectionError', () async {
        // Given
        final sut = HTTPApiClient.manager(client: client);

        // When
        when(
          encoder.encode(any, parameters: anyNamed('parameters')),
        ).thenThrow(const ConnectionException());

        final request = await sut.get('get', encoder: encoder);

        // Then
        expect(request.error, isA<ConnectionException>());
        expect(request.state, equals(RequestState.finished));
      });

      test('Should fail on CreateURLRequestFailed', () async {
        // Given
        final sut = HTTPApiClient.manager(client: client);

        // When
        when(
          encoder.encode(any, parameters: anyNamed('parameters')),
        ).thenThrow(const HttpException('faild'));

        final request = await sut.get('get', encoder: encoder);

        // Then
        expect(request.error, isA<CreateURLRequestException>());
        expect(request.state, equals(RequestState.finished));
      });

      test('Intercept should be called', () async {
        // Given
        final sut = HTTPApiClient.manager(
          client: client,
          interceptor: Interceptor(),
        );

        // When
        when(interceptor.intercept(any)).thenAnswer((_) async => {});
        when(
          encoder.encode(any, parameters: anyNamed('parameters')),
        ).thenAnswer((_) async => {});

        await sut.get('get', encoder: encoder, interceptor: interceptor);

        await Future.delayed(const Duration(seconds: 1), () => {});

        // Then
        verify(interceptor.intercept(any)).called(1);
      });

      test(
        'Should reuse the ongoing request for identical concurrent requests',
        () async {
          // Given
          final sut = HTTPApiClient.manager(client: client);
          final clientResponse = dio.Response<Uint8List>(
            data: Uint8List(10),
            statusCode: 200,
            requestOptions: dio.RequestOptions(method: HTTPMethod.get.rawValue),
          );

          // When
          when(
            client.requestUri<Uint8List>(
              any,
              data: anyNamed('data'),
              options: anyNamed('options'),
            ),
          ).thenAnswer((_) async => clientResponse);

          final firstRequest = await sut.get('/path/request/1');
          final secondRequest = await sut.get('/path/request/1');

          // Then
          expect(
            identical(firstRequest, secondRequest),
            isTrue,
            reason:
                'The same request should subscribe to the ongoing request '
                'to avoid redundant network calls.',
          );
          verify(
            client.requestUri(
              any,
              data: anyNamed('data'),
              options: anyNamed('options'),
            ),
          ).called(1);
        },
      );

      test('Ensures that when a request fails, a subsequent identical request '
          'does not reuse the failed requests response but instead creates '
          'a new request, demonstrating proper cache invalidation.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final failingResponseSerializer = MockSerializer(Exception());
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.get.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenThrow(const ConnectionException());

        final firstRequest = await sut.get('/path/request/1');

        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final secondRequest = await sut.get('/path/request/1');

        final firstResponse = await firstRequest.serializedResponse(
          failingResponseSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.isFailure, isTrue);
        expect(firstResponse.result.failure, isA<CreateURLRequestException>());
        expect(secondResponse.result.isFailure, isFalse);
        expect(secondResponse.result.failure, isNull);
        expect(secondResponse.result.success, equals('data'));
        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });

      test('A new request should be made upon cache invalidation, and the '
          'previous request should not be reused.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.get.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.get('/path/request/1');
        await firstRequest.serializedResponse(successfulDataSerializer);

        final secondRequest = await sut.get('/path/request/1');
        await secondRequest.serializedResponse(successfulDataSerializer);

        // Then
        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });

      test('Verifies that the serialized response is properly '
          'reused when a cached request is served, ensuring both '
          'serialization consistency and efficiency.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.get.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.get('/path/request/1');
        final secondRequest = await sut.get('/path/request/1');

        final firstResponse = await firstRequest.serializedResponse(
          successfulDataSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.success, equals('data'));
        expect(secondResponse.result.success, equals('data'));

        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(1);
      });

      test('Verifies that network requests with varying parameters '
          'are not incorrectly cached and reused, ensuring each '
          'request receives the appropriate unique response.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.get.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.get(
          '/path/request/1',
          parameters: {'foo': 'bar'},
          encoder: URLParameterEncoder(),
        );
        final secondRequest = await sut.get(
          '/path/request/1',
          parameters: {'baz': 'qux'},
          encoder: JSONParameterEncoder(),
        );

        final firstResponse = await firstRequest.serializedResponse(
          successfulDataSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.success, equals('data'));
        expect(secondResponse.result.success, equals('data'));

        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });

      test('Verifies that network requests with varying headers '
          'are not incorrectly cached and reused, ensuring each '
          'request receives the appropriate unique response.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.get.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.get(
          '/path/request/1',
          headers: HTTPHeaders.fromDictionary(const {'X-Header': 'foo'}),
        );
        final secondRequest = await sut.get(
          '/path/request/1',
          headers: HTTPHeaders.fromDictionary(const {'X-Header': 'baz'}),
        );

        final firstResponse = await firstRequest.serializedResponse(
          successfulDataSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.success, equals('data'));
        expect(secondResponse.result.success, equals('data'));

        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });

      test('Verifies that network requests with varying encoders '
          'are not incorrectly cached and reused, ensuring each '
          'request receives the appropriate unique response.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.get.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.request(
          '/path/request/1',
          method: HTTPMethod.get,
          parameters: {'foo': 'bar'},
          encoder: URLParameterEncoder(),
        );
        final secondRequest = await sut.request(
          '/path/request/1',
          method: HTTPMethod.get,
          parameters: {'baz': 'qux'},
          encoder: JSONParameterEncoder(),
        );

        final firstResponse = await firstRequest.serializedResponse(
          successfulDataSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.success, equals('data'));
        expect(secondResponse.result.success, equals('data'));

        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });
    });

    group('.patch()', () {
      test('Should apply correct parameters', () async {
        // Given
        final sut = HTTPApiClient(uri);
        final headers = HTTPHeaders.defaultHeaders()
          ..append(HTTPHeader.authorization('foo'));

        // When
        final request = await sut.patch('patch', headers: headers);

        // Then
        expect(request.headers, equals(headers));
        expect(request.method, equals(HTTPMethod.patch));
        expect(request.url, equals(Uri.parse('$uri/patch')));
      });

      test('Should combine headers', () async {
        // Given
        final header = HTTPHeader.authorization('foo');
        final header1 = HTTPHeader.accept('value');
        final sut = HTTPApiClient(uri)..setHeader(header);

        // When
        final request = await sut.patch(
          'patch',
          headers: HTTPHeaders(array: [header1]),
        );

        // Then
        expect(request.headers?.headerForKey('Authorization'), equals('foo'));
        expect(request.headers?.headerForKey('Accept'), equals('value'));
      });

      test('Should call didCreateRequest', () async {
        // Given
        final sut = HTTPApiClient(uri);

        // When
        final request = await sut.patch('patch');
        await Future.delayed(const Duration(seconds: 1), () => {});

        // Then
        expect(request.isReady, true);
      });

      test('Verify params of encode', () async {
        // Given
        final header = HTTPHeader.authorization('foo');
        final header1 = HTTPHeader.contentType('value');
        final headers = HTTPHeaders(array: [header, header1]);
        final parameters = {'foo': 'value', 'bar': 'val'};
        final sut = HTTPApiClient(uri);

        // When
        when(
          encoder.encode(any, parameters: anyNamed('parameters')),
        ).thenAnswer((_) async => {});

        await sut.patch(
          'patch',
          encoder: encoder,
          parameters: parameters,
          headers: headers,
        );

        await Future.delayed(const Duration(seconds: 1), () => {});

        final captured = verify(
          encoder.encode(captureAny, parameters: captureAnyNamed('parameters')),
        ).captured;

        // Then
        expect(captured[1], equals(parameters));
        expect(
          (captured[0] as Request).headers,
          equals(HTTPHeaders.defaultHeaders() + headers),
        );
      });

      test('Should fail on ConnectionError', () async {
        // Given
        final sut = HTTPApiClient.manager(client: client);

        // When
        when(
          encoder.encode(any, parameters: anyNamed('parameters')),
        ).thenThrow(const ConnectionException());

        final request = await sut.patch('patch', encoder: encoder);

        // Then
        expect(request.error, isA<ConnectionException>());
        expect(request.state, equals(RequestState.finished));
      });

      test('Should fail on CreateURLRequestFailed', () async {
        // Given
        final sut = HTTPApiClient.manager(client: client);

        // When
        when(
          encoder.encode(any, parameters: anyNamed('parameters')),
        ).thenThrow(const HttpException('fail'));

        final request = await sut.patch('patch', encoder: encoder);

        // Then
        expect(request.error, isA<CreateURLRequestException>());
        expect(request.state, equals(RequestState.finished));
      });

      test('Intercept should be called', () async {
        // Given
        final sut = HTTPApiClient.manager(
          client: client,
          interceptor: Interceptor(),
        );

        // When
        when(interceptor.intercept(any)).thenAnswer((_) async => {});
        when(
          encoder.encode(any, parameters: anyNamed('parameters')),
        ).thenAnswer((_) async => {});

        await sut.patch('patch', encoder: encoder, interceptor: interceptor);

        // Then
        verify(interceptor.intercept(any)).called(1);
      });

      test(
        'Should reuse the ongoing request for identical concurrent requests',
        () async {
          // Given
          final sut = HTTPApiClient.manager(client: client);
          final clientResponse = dio.Response<Uint8List>(
            data: Uint8List(10),
            statusCode: 200,
            requestOptions: dio.RequestOptions(
              method: HTTPMethod.patch.rawValue,
            ),
          );

          // When
          when(
            client.requestUri<Uint8List>(
              any,
              data: anyNamed('data'),
              options: anyNamed('options'),
            ),
          ).thenAnswer((_) async => clientResponse);

          final firstRequest = await sut.patch('/path/request/1');
          final secondRequest = await sut.patch('/path/request/1');

          // Then
          expect(
            identical(firstRequest, secondRequest),
            isTrue,
            reason:
                'The same request should subscribe to the ongoing request '
                'to avoid redundant network calls.',
          );
          verify(
            client.requestUri(
              any,
              data: anyNamed('data'),
              options: anyNamed('options'),
            ),
          ).called(1);
        },
      );

      test('Ensures that when a request fails, a subsequent identical request '
          'does not reuse the failed requests response but instead creates '
          'a new request, demonstrating proper cache invalidation.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final failingResponseSerializer = MockSerializer(Exception());
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.patch.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenThrow(const ConnectionException());

        final firstRequest = await sut.patch('/path/request/1');

        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final secondRequest = await sut.patch('/path/request/1');

        final firstResponse = await firstRequest.serializedResponse(
          failingResponseSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.isFailure, isTrue);
        expect(firstResponse.result.failure, isA<CreateURLRequestException>());
        expect(secondResponse.result.isFailure, isFalse);
        expect(secondResponse.result.failure, isNull);
        expect(secondResponse.result.success, equals('data'));
        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });

      test('A new request should be made upon cache invalidation, and the '
          'previous request should not be reused.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.patch.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.patch('/path/request/1');
        await firstRequest.serializedResponse(successfulDataSerializer);

        final secondRequest = await sut.patch('/path/request/1');
        await secondRequest.serializedResponse(successfulDataSerializer);

        // Then
        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });

      test('Verifies that the serialized response is properly '
          'reused when a cached request is served, ensuring both '
          'serialization consistency and efficiency.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.patch.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.patch('/path/request/1');
        final secondRequest = await sut.patch('/path/request/1');

        final firstResponse = await firstRequest.serializedResponse(
          successfulDataSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.success, equals('data'));
        expect(secondResponse.result.success, equals('data'));

        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(1);
      });

      test('Verifies that network requests with varying parameters '
          'are not incorrectly cached and reused, ensuring each '
          'request receives the appropriate unique response.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.patch.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.patch(
          '/path/request/1',
          parameters: {'foo': 'bar'},
        );
        final secondRequest = await sut.patch(
          '/path/request/1',
          parameters: {'baz': 'qux'},
        );

        final firstResponse = await firstRequest.serializedResponse(
          successfulDataSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.success, equals('data'));
        expect(secondResponse.result.success, equals('data'));

        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });

      test('Verifies that network requests with varying headers '
          'are not incorrectly cached and reused, ensuring each '
          'request receives the appropriate unique response.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.patch.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.patch(
          '/path/request/1',
          headers: HTTPHeaders.fromDictionary(const {'X-Header': 'foo'}),
        );
        final secondRequest = await sut.patch(
          '/path/request/1',
          headers: HTTPHeaders.fromDictionary(const {'X-Header': 'baz'}),
        );

        final firstResponse = await firstRequest.serializedResponse(
          successfulDataSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.success, equals('data'));
        expect(secondResponse.result.success, equals('data'));

        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });

      test('Verifies that network requests with varying encoders '
          'are not incorrectly cached and reused, ensuring each '
          'request receives the appropriate unique response.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.patch.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.patch(
          '/path/request',
          parameters: {'foo': 'bar'},
          encoder: URLParameterEncoder(),
        );
        final secondRequest = await sut.patch(
          '/path/request',
          parameters: {'baz': 'qux'},
          encoder: JSONParameterEncoder(),
        );

        final firstResponse = await firstRequest.serializedResponse(
          successfulDataSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.success, equals('data'));
        expect(secondResponse.result.success, equals('data'));

        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });
    });

    group('.post()', () {
      test('Should apply correct parameters', () async {
        // Given
        final sut = HTTPApiClient(uri);
        final headers = HTTPHeaders.defaultHeaders()
          ..append(HTTPHeader.authorization('foo'));

        // When
        final request = await sut.post('post', headers: headers);

        // Then
        expect(request.headers, equals(headers));
        expect(request.method, equals(HTTPMethod.post));
        expect(request.url, equals(Uri.parse('$uri/post')));
      });

      test('Should combine headers', () async {
        // Given
        final header = HTTPHeader.authorization('foo');
        final header1 = HTTPHeader.contentType('value');
        final sut = HTTPApiClient(uri)..setHeader(header);

        // When
        final request = await sut.post(
          'post',
          headers: HTTPHeaders(array: [header1]),
        );

        // Then
        expect(request.headers?.headerForKey('Authorization'), equals('foo'));
        expect(request.headers?.headerForKey('Content-Type'), equals('value'));
      });

      test('Should call didCreateRequest', () async {
        // Given
        final sut = HTTPApiClient(uri);

        // When
        final request = await sut.post('post');

        // Then
        expect(request.isReady, true);
      });

      test('Verify params of encode', () async {
        // Given
        final header = HTTPHeader.authorization('foo');
        final header1 = HTTPHeader.contentType('value');
        final headers = HTTPHeaders(array: [header, header1]);
        final parameters = {'foo': 'value', 'bar': 'val'};
        final sut = HTTPApiClient(uri);

        // When
        when(
          encoder.encode(any, parameters: anyNamed('parameters')),
        ).thenAnswer((_) async => {});

        await sut.post(
          'post',
          encoder: encoder,
          parameters: parameters,
          headers: headers,
        );

        final captured = verify(
          encoder.encode(captureAny, parameters: captureAnyNamed('parameters')),
        ).captured;

        // Then
        expect(captured[1], equals(parameters));
        expect(
          (captured[0] as Request).headers,
          equals(HTTPHeaders.defaultHeaders() + headers),
        );
      });

      test('Should on ConnectionError', () async {
        // Given
        final sut = HTTPApiClient.manager(client: client);

        // When
        when(
          encoder.encode(any, parameters: anyNamed('parameters')),
        ).thenThrow(const ConnectionException());

        final request = await sut.post('post', encoder: encoder);

        // Then
        expect(request.error, isA<ConnectionException>());
        expect(request.state, equals(RequestState.finished));
      });

      test('Should fail on CreateURLRequestFailed', () async {
        // Given
        final sut = HTTPApiClient.manager(client: client);

        // When
        when(
          encoder.encode(any, parameters: anyNamed('parameters')),
        ).thenThrow(const HttpException('failed'));

        final request = await sut.post('post', encoder: encoder);

        // Then
        expect(request.error, isA<CreateURLRequestException>());
        expect(request.state, equals(RequestState.finished));
      });

      test('Intercept should be called', () async {
        // Given
        final sut = HTTPApiClient.manager(
          client: client,
          interceptor: Interceptor(),
        );

        // When
        when(interceptor.intercept(any)).thenAnswer((_) async => {});
        when(
          encoder.encode(any, parameters: anyNamed('parameters')),
        ).thenAnswer((_) async => {});

        await sut.post('post', encoder: encoder, interceptor: interceptor);

        await Future.delayed(const Duration(seconds: 1), () => {});

        // Then
        verify(interceptor.intercept(any)).called(1);
      });

      test(
        'Should reuse the ongoing request for identical concurrent requests',
        () async {
          // Given
          final sut = HTTPApiClient.manager(client: client);
          final clientResponse = dio.Response<Uint8List>(
            data: Uint8List(10),
            statusCode: 200,
            requestOptions: dio.RequestOptions(
              method: HTTPMethod.post.rawValue,
            ),
          );

          // When
          when(
            client.requestUri<Uint8List>(
              any,
              data: anyNamed('data'),
              options: anyNamed('options'),
            ),
          ).thenAnswer((_) async => clientResponse);

          final firstRequest = await sut.post('/path/request/1');
          final secondRequest = await sut.post('/path/request/1');

          // Then
          expect(
            identical(firstRequest, secondRequest),
            isTrue,
            reason:
                'The same request should subscribe to the ongoing request '
                'to avoid redundant network calls.',
          );
          verify(
            client.requestUri(
              any,
              data: anyNamed('data'),
              options: anyNamed('options'),
            ),
          ).called(1);
        },
      );

      test('Ensures that when a request fails, a subsequent identical request '
          'does not reuse the failed requests response but instead creates '
          'a new request, demonstrating proper cache invalidation.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final failingResponseSerializer = MockSerializer(Exception());
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.post.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenThrow(const ConnectionException());

        final firstRequest = await sut.post('/path/request/1');

        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final secondRequest = await sut.post('/path/request/1');

        final firstResponse = await firstRequest.serializedResponse(
          failingResponseSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.isFailure, isTrue);
        expect(firstResponse.result.failure, isA<CreateURLRequestException>());
        expect(secondResponse.result.isFailure, isFalse);
        expect(secondResponse.result.failure, isNull);
        expect(secondResponse.result.success, equals('data'));
        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });

      test('A new request should be made upon cache invalidation, and the '
          'previous request should not be reused.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.post.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.post('/path/request/1');
        await firstRequest.serializedResponse(successfulDataSerializer);

        final secondRequest = await sut.post('/path/request/1');
        await secondRequest.serializedResponse(successfulDataSerializer);

        // Then
        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });

      test('Verifies that the serialized response is properly '
          'reused when a cached request is served, ensuring both '
          'serialization consistency and efficiency.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.post.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.post('/path/request/1');
        final secondRequest = await sut.post('/path/request/1');

        final firstResponse = await firstRequest.serializedResponse(
          successfulDataSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.success, equals('data'));
        expect(secondResponse.result.success, equals('data'));

        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(1);
      });

      test('Verifies that network requests with varying parameters '
          'are not incorrectly cached and reused, ensuring each '
          'request receives the appropriate unique response.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.post.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.post(
          '/path/request/1',
          parameters: {'foo': 'bar'},
        );
        final secondRequest = await sut.post(
          '/path/request/1',
          parameters: {'baz': 'qux'},
        );

        final firstResponse = await firstRequest.serializedResponse(
          successfulDataSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.success, equals('data'));
        expect(secondResponse.result.success, equals('data'));

        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });

      test('Verifies that network requests with varying headers '
          'are not incorrectly cached and reused, ensuring each '
          'request receives the appropriate unique response.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.post.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.post(
          '/path/request/1',
          headers: HTTPHeaders.fromDictionary(const {'X-Header': 'foo'}),
        );
        final secondRequest = await sut.post(
          '/path/request/1',
          headers: HTTPHeaders.fromDictionary(const {'X-Header': 'baz'}),
        );

        final firstResponse = await firstRequest.serializedResponse(
          successfulDataSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.success, equals('data'));
        expect(secondResponse.result.success, equals('data'));

        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });

      test('Verifies that network requests with varying encoders '
          'are not incorrectly cached and reused, ensuring each '
          'request receives the appropriate unique response.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.post.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.post(
          '/path/request',
          parameters: {'foo': 'bar'},
          encoder: URLParameterEncoder(),
        );
        final secondRequest = await sut.post(
          '/path/request',
          parameters: {'baz': 'qux'},
          encoder: JSONParameterEncoder(),
        );

        final firstResponse = await firstRequest.serializedResponse(
          successfulDataSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.success, equals('data'));
        expect(secondResponse.result.success, equals('data'));

        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });
    });

    group('.put()', () {
      test('Should apply correct parameters', () async {
        // Given
        final sut = HTTPApiClient(uri);
        final headers = HTTPHeaders.defaultHeaders()
          ..append(HTTPHeader.authorization('foo'));

        // When
        final request = await sut.put('put', headers: headers);

        // Then
        expect(request.headers, equals(headers));
        expect(request.method, equals(HTTPMethod.put));
        expect(request.url, equals(Uri.parse('$uri/put')));
      });

      test('Should combine headers', () async {
        // Given
        final header = HTTPHeader.authorization('foo');
        final header1 = HTTPHeader.contentType('value');
        final sut = HTTPApiClient(uri)..setHeader(header);

        // When
        final request = await sut.put(
          'put',
          headers: HTTPHeaders(array: [header1]),
        );

        // Then
        expect(request.headers?.headerForKey('Authorization'), equals('foo'));

        expect(request.headers?.headerForKey('Content-Type'), equals('value'));
      });

      test('Should call didCreateRequest()', () async {
        // Given
        final sut = HTTPApiClient(uri);

        // When
        final request = await sut.put('put');

        // Then
        expect(request.isReady, true);
      });

      test('Verify params of encode', () async {
        // Given
        final header = HTTPHeader.authorization('foo');
        final header1 = HTTPHeader.contentType('value');
        final headers = HTTPHeaders(array: [header, header1]);
        final parameters = {'foo': 'value', 'bar': 'val'};
        final sut = HTTPApiClient(uri);

        // When
        when(
          encoder.encode(any, parameters: anyNamed('parameters')),
        ).thenAnswer((_) async => {});

        await sut.put(
          'put',
          encoder: encoder,
          parameters: parameters,
          headers: headers,
        );

        final captured = verify(
          encoder.encode(captureAny, parameters: captureAnyNamed('parameters')),
        ).captured;

        // Then
        expect(captured[1], equals(parameters));
        expect(
          (captured[0] as Request).headers,
          equals(HTTPHeaders.defaultHeaders() + headers),
        );
      });

      test('Should fail on ConnectionError', () async {
        // Given
        final sut = HTTPApiClient.manager(client: client);

        // When
        when(
          encoder.encode(any, parameters: anyNamed('parameters')),
        ).thenThrow(const ConnectionException());

        final request = await sut.put('put', encoder: encoder);

        // Then
        expect(request.error, isA<ConnectionException>());
        expect(request.state, equals(RequestState.finished));
      });

      test('Should ont CreateURLRequestFailed', () async {
        // Given
        final sut = HTTPApiClient.manager(client: client);

        // When
        when(
          encoder.encode(any, parameters: anyNamed('parameters')),
        ).thenThrow(const HttpException('failed'));

        final request = await sut.put('put', encoder: encoder);

        // Then
        expect(request.error, isA<CreateURLRequestException>());
        expect(request.state, equals(RequestState.finished));
      });

      test('Intercept should be called', () async {
        // Given
        final sut = HTTPApiClient.manager(
          client: client,
          interceptor: Interceptor(),
        );

        // When
        when(interceptor.intercept(any)).thenAnswer((_) async => {});
        when(
          encoder.encode(any, parameters: anyNamed('parameters')),
        ).thenAnswer((_) async => {});

        await sut.put('put', encoder: encoder, interceptor: interceptor);

        // Then
        verify(interceptor.intercept(any)).called(1);
      });

      test(
        'Should reuse the ongoing request for identical concurrent requests',
        () async {
          // Given
          final sut = HTTPApiClient.manager(client: client);
          final clientResponse = dio.Response<Uint8List>(
            data: Uint8List(10),
            statusCode: 200,
            requestOptions: dio.RequestOptions(method: HTTPMethod.put.rawValue),
          );

          // When
          when(
            client.requestUri<Uint8List>(
              any,
              data: anyNamed('data'),
              options: anyNamed('options'),
            ),
          ).thenAnswer((_) async => clientResponse);

          final firstRequest = await sut.put('/path/request/1');
          final secondRequest = await sut.put('/path/request/1');

          // Then
          expect(
            identical(firstRequest, secondRequest),
            isTrue,
            reason:
                'The same request should subscribe to the ongoing request '
                'to avoid redundant network calls.',
          );
          verify(
            client.requestUri(
              any,
              data: anyNamed('data'),
              options: anyNamed('options'),
            ),
          ).called(1);
        },
      );

      test('Ensures that when a request fails, a subsequent identical request '
          'does not reuse the failed requests response but instead creates '
          'a new request, demonstrating proper cache invalidation.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final failingResponseSerializer = MockSerializer(Exception());
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.put.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenThrow(const ConnectionException());

        final firstRequest = await sut.put('/path/request/1');

        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final secondRequest = await sut.put('/path/request/1');

        final firstResponse = await firstRequest.serializedResponse(
          failingResponseSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.isFailure, isTrue);
        expect(firstResponse.result.failure, isA<CreateURLRequestException>());
        expect(secondResponse.result.isFailure, isFalse);
        expect(secondResponse.result.failure, isNull);
        expect(secondResponse.result.success, equals('data'));
        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });

      test('A new request should be made upon cache invalidation, and the '
          'previous request should not be reused.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.put.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.put('/path/request/1');
        await firstRequest.serializedResponse(successfulDataSerializer);

        final secondRequest = await sut.put('/path/request/1');
        await secondRequest.serializedResponse(successfulDataSerializer);

        // Then
        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });

      test('Verifies that the serialized response is properly '
          'reused when a cached request is served, ensuring both '
          'serialization consistency and efficiency.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.put.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.put('/path/request/1');
        final secondRequest = await sut.put('/path/request/1');

        final firstResponse = await firstRequest.serializedResponse(
          successfulDataSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.success, equals('data'));
        expect(secondResponse.result.success, equals('data'));

        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(1);
      });

      test('Verifies that network requests with varying parameters '
          'are not incorrectly cached and reused, ensuring each '
          'request receives the appropriate unique response.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.put.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.put(
          '/path/request/1',
          parameters: {'foo': 'bar'},
        );
        final secondRequest = await sut.put(
          '/path/request/1',
          parameters: {'baz': 'qux'},
        );

        final firstResponse = await firstRequest.serializedResponse(
          successfulDataSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.success, equals('data'));
        expect(secondResponse.result.success, equals('data'));

        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });

      test('Verifies that network requests with varying headers '
          'are not incorrectly cached and reused, ensuring each '
          'request receives the appropriate unique response.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.put.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.put(
          '/path/request/1',
          headers: HTTPHeaders.fromDictionary(const {'X-Header': 'foo'}),
        );
        final secondRequest = await sut.put(
          '/path/request/1',
          headers: HTTPHeaders.fromDictionary(const {'X-Header': 'baz'}),
        );

        final firstResponse = await firstRequest.serializedResponse(
          successfulDataSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.success, equals('data'));
        expect(secondResponse.result.success, equals('data'));

        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });

      test('Verifies that network requests with varying encoders '
          'are not incorrectly cached and reused, ensuring each '
          'request receives the appropriate unique response.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.put.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.put(
          '/path/request',
          parameters: {'foo': 'bar'},
          encoder: URLParameterEncoder(),
        );
        final secondRequest = await sut.put(
          '/path/request',
          parameters: {'baz': 'qux'},
          encoder: JSONParameterEncoder(),
        );

        final firstResponse = await firstRequest.serializedResponse(
          successfulDataSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.success, equals('data'));
        expect(secondResponse.result.success, equals('data'));

        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });
    });

    group('.request()', () {
      test('Should apply correct parameters', () async {
        // Given
        final sut = HTTPApiClient(uri);
        final headers = HTTPHeaders.defaultHeaders()
          ..append(HTTPHeader.authorization('foo'));

        // When
        final request = await sut.request(
          'get',
          headers: headers,
          method: HTTPMethod.get,
        );

        // Then
        expect(request.headers, equals(headers));
        expect(request.method, equals(HTTPMethod.get));
        expect(request.url, equals(Uri.parse('$uri/get')));
      });

      test('Should combine headers', () async {
        // Given
        final header = HTTPHeader.authorization('foo');
        final header1 = HTTPHeader.contentType('value');
        final sut = HTTPApiClient(uri)..setHeader(header);

        // When
        final request = await sut.request(
          'get',
          headers: HTTPHeaders(array: [header1]),
          method: HTTPMethod.get,
        );

        // Then
        expect(request.headers?.headerForKey('Authorization'), equals('foo'));
        expect(request.headers?.headerForKey('Content-Type'), equals('value'));
      });

      test('Should call didCreateRequest()', () async {
        // Given
        final sut = HTTPApiClient(uri);

        // When
        final request = await sut.request('get', method: HTTPMethod.get);
        await Future.delayed(const Duration(seconds: 1), () => {});

        // Then
        expect(request.isReady, true);
      });

      test('Verify params of encode', () async {
        // Given
        final header = HTTPHeader.authorization('foo');
        final header1 = HTTPHeader.contentType('value');
        final headers = HTTPHeaders(array: [header, header1]);
        final parameters = {'foo': 'value', 'bar': 'val'};
        final sut = HTTPApiClient(uri);

        // When
        when(
          encoder.encode(any, parameters: anyNamed('parameters')),
        ).thenAnswer((_) async => {});

        await sut.request(
          'get',
          encoder: encoder,
          parameters: parameters,
          headers: headers,
          method: HTTPMethod.get,
        );

        await Future.delayed(const Duration(seconds: 1), () => {});

        final captured = verify(
          encoder.encode(captureAny, parameters: captureAnyNamed('parameters')),
        ).captured;

        // Then
        expect(captured[1], equals(parameters));
        expect(
          (captured[0] as Request).headers,
          equals(HTTPHeaders.defaultHeaders() + headers),
        );
      });

      test('Should fail on ConnectionError', () async {
        // Given
        final sut = HTTPApiClient.manager(client: client);

        // When
        when(
          encoder.encode(any, parameters: anyNamed('parameters')),
        ).thenThrow(const ConnectionException());

        final request = await sut.request(
          'get',
          encoder: encoder,
          method: HTTPMethod.get,
        );

        // Then
        expect(request.error, isA<ConnectionException>());
        expect(request.state, equals(RequestState.finished));
      });

      test('Should fail on CreateURLRequestFailed', () async {
        // Given
        final sut = HTTPApiClient.manager(client: client);

        // When
        when(
          encoder.encode(any, parameters: anyNamed('parameters')),
        ).thenThrow(const HttpException('failed'));

        final request = await sut.request(
          'get',
          encoder: encoder,
          method: HTTPMethod.get,
        );

        // Then
        expect(request.error, isA<CreateURLRequestException>());
        expect(request.state, equals(RequestState.finished));
      });

      test('Intercept should be called', () async {
        // Given
        final sut = HTTPApiClient.manager(
          client: client,
          interceptor: Interceptor(),
        );

        // When
        when(interceptor.intercept(any)).thenAnswer((_) async => {});
        when(
          encoder.encode(any, parameters: anyNamed('parameters')),
        ).thenAnswer((_) async => {});

        await sut.request(
          'get',
          encoder: encoder,
          interceptor: interceptor,
          method: HTTPMethod.get,
        );

        // Then
        verify(interceptor.intercept(any)).called(1);
      });

      test(
        'Should reuse the ongoing request for identical concurrent requests',
        () async {
          // Given
          final sut = HTTPApiClient.manager(client: client);
          final clientResponse = dio.Response<Uint8List>(
            data: Uint8List(10),
            statusCode: 200,
            requestOptions: dio.RequestOptions(method: HTTPMethod.get.rawValue),
          );

          // When
          when(
            client.requestUri<Uint8List>(
              any,
              data: anyNamed('data'),
              options: anyNamed('options'),
            ),
          ).thenAnswer((_) async => clientResponse);

          final firstRequest = await sut.request(
            '/path/request/1',
            method: HTTPMethod.get,
          );
          final secondRequest = await sut.request(
            '/path/request/1',
            method: HTTPMethod.get,
          );

          // Then
          expect(
            identical(firstRequest, secondRequest),
            isTrue,
            reason:
                'The same request should subscribe to the ongoing request '
                'to avoid redundant network calls.',
          );
          verify(
            client.requestUri(
              any,
              data: anyNamed('data'),
              options: anyNamed('options'),
            ),
          ).called(1);
        },
      );

      test('Ensures that when a request fails, a subsequent identical request '
          'does not reuse the failed requests response but instead creates '
          'a new request, demonstrating proper cache invalidation.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final failingResponseSerializer = MockSerializer(Exception());
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.get.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenThrow(const ConnectionException());

        final firstRequest = await sut.request(
          '/path/request/1',
          method: HTTPMethod.get,
        );

        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final secondRequest = await sut.request(
          '/path/request/1',
          method: HTTPMethod.get,
        );

        final firstResponse = await firstRequest.serializedResponse(
          failingResponseSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.isFailure, isTrue);
        expect(firstResponse.result.failure, isA<CreateURLRequestException>());
        expect(secondResponse.result.isFailure, isFalse);
        expect(secondResponse.result.failure, isNull);
        expect(secondResponse.result.success, equals('data'));
        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });

      test('A new request should be made upon cache invalidation, and the '
          'previous request should not be reused.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.get.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.request(
          '/path/request/1',
          method: HTTPMethod.get,
        );
        await firstRequest.serializedResponse(successfulDataSerializer);

        final secondRequest = await sut.request(
          '/path/request/1',
          method: HTTPMethod.get,
        );
        await secondRequest.serializedResponse(successfulDataSerializer);

        // Then
        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });

      test('Verifies that the serialized response is properly '
          'reused when a cached request is served, ensuring both '
          'serialization consistency and efficiency.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.get.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.request(
          '/path/request/1',
          method: HTTPMethod.get,
        );
        final secondRequest = await sut.request(
          '/path/request/1',
          method: HTTPMethod.get,
        );

        final firstResponse = await firstRequest.serializedResponse(
          successfulDataSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.success, equals('data'));
        expect(secondResponse.result.success, equals('data'));

        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(1);
      });

      test('Verifies that network requests with varying parameters '
          'are not incorrectly cached and reused, ensuring each '
          'request receives the appropriate unique response.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.get.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.request(
          '/path/request/1',
          method: HTTPMethod.get,
          parameters: {'foo': 'bar'},
        );
        final secondRequest = await sut.request(
          '/path/request/1',
          method: HTTPMethod.get,
          parameters: {'baz': 'qux'},
        );

        final firstResponse = await firstRequest.serializedResponse(
          successfulDataSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.success, equals('data'));
        expect(secondResponse.result.success, equals('data'));

        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });

      test('Verifies that network requests with varying headers '
          'are not incorrectly cached and reused, ensuring each '
          'request receives the appropriate unique response.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.get.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.request(
          '/path/request/1',
          method: HTTPMethod.get,
          headers: HTTPHeaders.fromDictionary(const {'X-Header': 'foo'}),
        );
        final secondRequest = await sut.request(
          '/path/request/1',
          method: HTTPMethod.get,
          headers: HTTPHeaders.fromDictionary(const {'X-Header': 'baz'}),
        );

        final firstResponse = await firstRequest.serializedResponse(
          successfulDataSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.success, equals('data'));
        expect(secondResponse.result.success, equals('data'));

        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });

      test('Verifies that network requests with varying encoders '
          'are not incorrectly cached and reused, ensuring each '
          'request receives the appropriate unique response.', () async {
        // Given
        final successfulDataSerializer = MockSerializer();
        final sut = HTTPApiClient.manager(client: client);
        final clientResponse = dio.Response<Uint8List>(
          data: Uint8List(10),
          statusCode: 200,
          requestOptions: dio.RequestOptions(method: HTTPMethod.get.rawValue),
        );

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenAnswer((_) async => clientResponse);

        final firstRequest = await sut.request(
          '/path/request/1',
          method: HTTPMethod.get,
          parameters: {'foo': 'bar'},
          encoder: URLParameterEncoder(),
        );
        final secondRequest = await sut.request(
          '/path/request/1',
          method: HTTPMethod.get,
          parameters: {'baz': 'qux'},
          encoder: JSONParameterEncoder(),
        );

        final firstResponse = await firstRequest.serializedResponse(
          successfulDataSerializer,
        );
        final secondResponse = await secondRequest.serializedResponse(
          successfulDataSerializer,
        );

        // Then
        expect(firstResponse.result.success, equals('data'));
        expect(secondResponse.result.success, equals('data'));

        verify(
          client.requestUri(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).called(2);
      });
    });

    group('.upload()', () {
      test('Should apply correct parameters', () async {
        // Given
        final sut = HTTPApiClient(uri);
        final headers = HTTPHeaders.defaultHeaders()
          ..append(HTTPHeader.authorization('foo'));
        final fileData = Uint8List.fromList([1, 2, 3, 4]);

        // When
        final request = await sut.upload(
          'upload',
          headers: headers,
          method: HTTPMethod.post,
          file: MultiPartFormFile(
            name: 'file',
            data: fileData,
            mimeType: MultiPartFormMimeType.csv(),
          ),
        );

        // Then
        expect(request.headers, equals(headers));
        expect(request.method, equals(HTTPMethod.post));
        expect(request.url, equals(Uri.parse('$uri/upload')));
      });

      test('Should combine headers', () async {
        // Given
        final header = HTTPHeader.authorization('foo');
        final header1 = HTTPHeader.contentType('value');
        final sut = HTTPApiClient(uri)..setHeader(header);
        final fileData = Uint8List.fromList([1, 2, 3, 4]);

        // When
        final request = await sut.upload(
          'uploads',
          headers: HTTPHeaders(array: [header1]),
          method: HTTPMethod.post,
          file: MultiPartFormFile(
            name: 'file',
            data: fileData,
            mimeType: MultiPartFormMimeType.csv(),
          ),
        );

        // Then
        expect(request.headers?.headerForKey('Authorization'), equals('foo'));
        expect(request.headers?.headerForKey('Content-Type'), equals('value'));
      });

      test('Should fail on ConnectionError', () async {
        // Given
        final sut = HTTPApiClient.manager(client: client);
        final fileData = Uint8List.fromList([1, 2, 3, 4]);

        // When
        when(
          client.requestUri<Uint8List>(
            any,
            data: anyNamed('data'),
            options: anyNamed('options'),
          ),
        ).thenThrow(const ConnectionException());

        final request = await sut.upload(
          'upload',
          method: HTTPMethod.post,
          file: MultiPartFormFile(
            name: 'file',
            data: fileData,
            mimeType: MultiPartFormMimeType.csv(),
          ),
        );

        // Then
        expect(request.error, isA<ConnectionException>());
        expect(request.state, equals(RequestState.finished));
      });
    });

    group('.retryResult()', () {
      test('Should not retry if a retrier has failed', () async {
        // Given
        final retrier = _RequestRetrier();
        final sut = HTTPApiClient(
          uri,
          interceptor: Interceptor(retriers: [retrier]),
        );
        final request = await sut.get('path');

        // When
        final retryResult = await sut.retryResult(
          request: request,
          error: const ConnectionException(error: 'message'),
        );

        // Then
        expect(retryResult.error, isA<RequestRetryFailed>());
        expect(retryResult.type, equals(RetryResultType.doNotRetry));
      });
    });

    group('.setHeader()', () {
      test('Should be contain a header', () async {
        // Given
        final header = HTTPHeader.authorization('foo');
        final header1 = HTTPHeader.contentType('value');
        final sut = HTTPApiClient(uri)..setHeader(header);

        // When
        final request = await sut.get(
          'get',
          headers: HTTPHeaders(array: [header1]),
        );

        // Then
        expect(request.headers?.headerForKey('Authorization'), equals('foo'));
        expect(request.headers?.headerForKey('Content-Type'), equals('value'));
      });
    });
  });
}
