// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

// ignore_for_file: void_checks

import 'dart:async';
import 'dart:io';

import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:network/network.dart';
import 'package:test/test.dart';
import '../mocks/mocks.dart';

import 'request_test.mocks.dart';

extension _StringX on String {
  /// Returns the curl components from the current string
  List<String> get curlComponents => split(
    '\\\n\t',
  ).where((element) => element.isNotEmpty && element != r'\').toList();
}

class _RequestMonitor extends RequestMonitor {}

class _HTTPBinResponse {
  //#region Initializers

  _HTTPBinResponse({required this.headers, required this.origin});

  factory _HTTPBinResponse.fromJson(Map<String, dynamic> json) {
    return _HTTPBinResponse(
      headers: json['headers'] as Map<String, dynamic>,
      origin: json['origin'] as String,
    );
  }

  //#endregion

  /// The response headers
  final Map<String, dynamic> headers;

  /// The ip origin
  final String origin;
}

class _RequestRetrier extends RequestRetrier {
  bool isRetryInvoked = false;

  @override
  Future<RetryResult> retry(
    Request request, {
    required ApiClient apiClient,
    required Exception error,
  }) async {
    isRetryInvoked = true;
    return RetryResult.retry();
  }
}

@GenerateMocks([Encoder, RequestMonitor])
void main() {
  const uri = 'https://httpbin.org';
  late HTTPApiClient connection;

  setUp(() {
    connection = HTTPApiClient(uri);
  });

  group('RequestTests', () {
    group('.monitor()', () {
      test('Receives appropriate lifetime events', () async {
        // Given
        final monitor = MockRequestMonitor();
        final connection = HTTPApiClient(
          uri,
          monitors: [monitor, _RequestMonitor()],
        );

        // When
        when(monitor.requestDidInitialize(any)).thenReturn(<String, dynamic>{});
        when(monitor.requestDidResume(any)).thenReturn(<String, dynamic>{});
        when(monitor.requestDidComplete(any)).thenReturn(<String, dynamic>{});
        when(
          monitor.requestDidValidate(
            any,
            data: anyNamed('data'),
            response: anyNamed('response'),
            result: anyNamed('result'),
          ),
        ).thenReturn(<String, dynamic>{});

        when(
          monitor.requestDidParseResponse(any, response: anyNamed('response')),
        ).thenReturn({});

        final sut = await connection.get('get')
          ..validate();

        await sut.responseJSON();

        // Then
        verify(monitor.requestDidInitialize(any)).called(1);
        verify(monitor.requestDidResume(any)).called(1);
        verify(monitor.requestDidComplete(any)).called(1);
        verify(
          monitor.requestDidValidate(
            any,
            data: anyNamed('data'),
            response: anyNamed('response'),
            result: anyNamed('result'),
          ),
        ).called(1);

        verify(
          monitor.requestDidParseResponse(any, response: anyNamed('response')),
        ).called(1);
      });

      test('Receives appropriate events on failed initialization', () async {
        // Given
        final encoder = MockEncoder();
        final monitor = MockRequestMonitor();
        final connection = HTTPApiClient(
          uri,
          monitors: [monitor, _RequestMonitor()],
        );

        // When
        when(monitor.requestDidResume(any)).thenReturn({});
        when(monitor.requestDidComplete(any)).thenReturn({});
        when(
          encoder.encode(any, parameters: anyNamed('parameters')),
        ).thenThrow(const HttpException('Failed'));

        when(
          monitor.requestDidFailToInitialize(any, error: anyNamed('error')),
        ).thenReturn({});

        when(
          monitor.requestDidParseResponse(any, response: anyNamed('response')),
        ).thenReturn({});

        await connection.get('get', encoder: encoder);

        // Then
        verify(monitor.requestDidComplete(any)).called(1);
        verify(
          monitor.requestDidFailToInitialize(any, error: anyNamed('error')),
        ).called(1);
      });

      test('Receives appropriate lifetime events on failure', () async {
        // Given
        final monitor = MockRequestMonitor();
        final connection = HTTPApiClient(
          uri,
          monitors: [monitor, _RequestMonitor()],
        );

        // When
        when(monitor.requestDidInitialize(any)).thenReturn(<String, dynamic>{});
        when(monitor.requestDidCancel(any)).thenReturn(<String, dynamic>{});
        when(monitor.requestDidComplete(any)).thenReturn(<String, dynamic>{});
        when(monitor.requestDidResume(any)).thenReturn(<String, dynamic>{});
        when(
          monitor.requestDidFailToInitialize(any, error: anyNamed('error')),
        ).thenReturn({});

        when(
          monitor.requestDidParseResponse(any, response: anyNamed('response')),
        ).thenReturn(<String, dynamic>{});

        final sut = await connection.get('get');

        sut
          ..cancel()
          ..validate();

        await sut.responseJSON();

        // Then
        verify(monitor.requestDidInitialize(any)).called(1);
        verify(monitor.requestDidCancel(any)).called(1);
        verify(monitor.requestDidComplete(any)).called(1);
        verify(
          monitor.requestDidParseResponse(any, response: anyNamed('response')),
        ).called(1);
      });
    });

    group('.prepareForRetry()', () {
      test('Should increase retry count', () async {
        // Given
        var initialRetryCount = 0;
        final sut = await connection.get('get');

        // When
        initialRetryCount = sut.retryCount;
        sut.prepareForRetry();

        // Then
        expect(initialRetryCount, equals(0));
        expect(sut.retryCount, equals(1));
      });
    });

    group('.toString()', () {
      test('Should return a String', () {
        // Given, When
        final sut = Request(
          method: HTTPMethod.get,
          url: Uri.parse('https://httpbin.org'),
        );

        final result = sut.toString();

        // Then
        expect(result, equals('HTTPMethod.get https://httpbin.org'));
        expect(sut.state, equals(RequestState.initialized));
      });
    });

    group('.retryOrComplete()', () {
      test('Should call delegate and retrier', () async {
        // Given
        final retrier = _RequestRetrier();
        final connection = HTTPApiClient(
          uri,
          interceptor: Interceptor(retriers: [retrier]),
        );
        final sut = await connection.get('get');

        // When
        await sut.retryOrComplete(const ConnectionException());

        // Then
        expect(retrier.isRetryInvoked, equals(true));
      });
    });

    group('.resume()', () {
      test('Should throw a exception', () {
        // Given, When
        final sut = Request(
          method: HTTPMethod.get,
          url: Uri.parse('https://httpbin.org'),
        );

        // Then
        expect(sut.resume, throwsA(isA<UnimplementedError>()));
      });
    });

    group('.setState()', () {
      test('Should set state from initialized to cancelled', () async {
        // Given, When
        final sut = Request(method: HTTPMethod.get, url: Uri.parse(uri))
          ..state = RequestState.cancelled;

        // Then
        expect(sut.state, equals(RequestState.cancelled));
      });

      test('Should set state from initialized to finished', () async {
        // Given, When
        final sut = Request(method: HTTPMethod.get, url: Uri.parse(uri))
          ..state = RequestState.finished;

        // Then
        expect(sut.state, equals(RequestState.finished));
      });

      test('Should set state from initialized to initialized', () async {
        // Given, When
        final sut = Request(method: HTTPMethod.get, url: Uri.parse(uri))
          ..state = RequestState.initialized;

        // Then
        expect(sut.state, equals(RequestState.initialized));
      });

      test('Should set state from initialized to resumed', () async {
        // Given, When
        final sut = Request(method: HTTPMethod.get, url: Uri.parse(uri))
          ..state = RequestState.resumed;

        // Then
        expect(sut.state, equals(RequestState.resumed));
      });

      test('Should set state from resumed to cancelled', () async {
        // Given, When
        final sut = Request(method: HTTPMethod.get, url: Uri.parse(uri))
          ..state = RequestState.resumed
          ..state = RequestState.cancelled;

        // Then
        expect(sut.state, equals(RequestState.cancelled));
      });

      test('Should set state from resumed to finished', () async {
        // Given, When
        final sut = Request(method: HTTPMethod.get, url: Uri.parse(uri))
          ..state = RequestState.resumed
          ..state = RequestState.finished;

        // Then
        expect(sut.state, equals(RequestState.finished));
      });

      test('Should set state from resumed to resumed', () async {
        // Given, When
        final sut = Request(method: HTTPMethod.get, url: Uri.parse(uri))
          ..state = RequestState.resumed
          ..state = RequestState.resumed;

        // Then
        expect(sut.state, equals(RequestState.resumed));
      });

      test('Should not set state from resumed to initialized', () async {
        // Given
        final sut = Request(method: HTTPMethod.get, url: Uri.parse(uri));

        // When
        try {
          sut
            ..state = RequestState.resumed
            ..state = RequestState.initialized;
        } catch (_) {}

        // Then
        expect(sut.state, equals(RequestState.resumed));
      });

      test('Should not set state from finished to initialized', () async {
        // Given
        final sut = Request(method: HTTPMethod.get, url: Uri.parse(uri));

        // When
        try {
          sut
            ..state = RequestState.finished
            ..state = RequestState.initialized;
        } catch (_) {}

        // Then
        expect(sut.state, equals(RequestState.finished));
      });

      test('Should not set state from finished to cancelled', () async {
        // Given
        final sut = Request(method: HTTPMethod.get, url: Uri.parse(uri));

        // When
        try {
          sut
            ..state = RequestState.finished
            ..state = RequestState.cancelled;
        } catch (_) {}

        // Then
        expect(sut.state, equals(RequestState.finished));
      });

      test('Should not set state from finished to resumed', () async {
        // Given
        final sut = Request(method: HTTPMethod.get, url: Uri.parse(uri));

        // When
        try {
          sut
            ..state = RequestState.finished
            ..state = RequestState.resumed;
        } catch (_) {}

        // Then
        expect(sut.state, equals(RequestState.finished));
      });

      test('Should not set state from cancelled to initialized', () async {
        // Given
        final sut = Request(method: HTTPMethod.get, url: Uri.parse(uri));

        // When
        try {
          sut
            ..state = RequestState.cancelled
            ..state = RequestState.initialized;
        } catch (_) {}

        // Then
        expect(sut.state, equals(RequestState.cancelled));
      });

      test('Should not set state from cancelled to finished', () async {
        // Given
        final sut = Request(method: HTTPMethod.get, url: Uri.parse(uri));

        // When
        try {
          sut
            ..state = RequestState.cancelled
            ..state = RequestState.finished;
        } catch (_) {}

        // Then
        expect(sut.state, equals(RequestState.cancelled));
      });

      test('Should not set state from cancelled to resumed', () async {
        // Given
        final sut = Request(method: HTTPMethod.get, url: Uri.parse(uri));

        // When
        try {
          sut
            ..state = RequestState.cancelled
            ..state = RequestState.resumed;
        } catch (_) {}

        // Then
        expect(sut.state, equals(RequestState.cancelled));
      });
    });
  });

  group('DataRequestTests', () {
    group('.resume()', () {
      test('Should throw an exception if the request has '
          'not been initialized', () {
        // Given, When
        final sut = DataRequest(
          method: HTTPMethod.get,
          url: Uri.parse('https://httpbin.org'),
        );

        // Then
        expect(sut.resume, throwsA(isA<RequestFailedException>()));
      });
    });

    group('.responseOf()', () {
      test('Returns correct value', () async {
        // Given
        final sut = await connection.get('get');

        // When
        final response = await sut.responseOf<_HTTPBinResponse>(
          // ignore: unnecessary_lambdas
          (json) => _HTTPBinResponse.fromJson(json as Map<String, dynamic>),
        );

        // Then
        expect(response.result.success, isA<_HTTPBinResponse>());
        expect(response.result.success?.headers, isNotEmpty);
        expect(response.result.success?.origin, isNotEmpty);
      });

      test('Should fail if parsing fails', () async {
        // Given
        final sut = await connection.get('get');

        // When
        final response = await sut.responseOf((_) => throw Exception());

        // Then
        expect(response.result.isFailure, true);
        expect(response.result.failure, isA<ConnectionException>());
      });
    });

    group('.serializedResponse()', () {
      test('Returns correct value', () async {
        // Given
        final serializer = MockSerializer();
        final sut = await connection.get('get');

        // When
        final response = await sut.serializedResponse(serializer);

        // Then
        expect(response.result.success, isA<String>());
      });

      test('Should fail if parsing fails', () async {
        // Given
        final serializer = MockSerializer(Exception());
        final sut = await connection.get('get');

        // Given, When
        final response = await sut.serializedResponse(serializer);

        // Then
        expect(response.result.isFailure, true);
        expect(response.result.failure, isA<ConnectionException>());
      });
    });

    group('.toString()', () {
      test('Delete request CURL description', () async {
        // Given
        var components = <String>[];
        final sut = await connection.delete('delete');

        // When
        components = sut.toString().curlComponents;

        // Then
        expect(components[0], equals('curl --location'));
        expect(
          components[1],
          equals('--request DELETE "https://httpbin.org/delete"'),
        );
        expect(
          components.last,
          equals('--header "Accept-Language: ${Platform.localeName};q=1"'),
        );
      });

      test('DELETE request with custom headers CURL description', () async {
        // Given, When
        final sut = await connection.delete(
          'delete',
          headers: HTTPHeaders.fromDictionary(const {'X-Header': 'foo'}),
        );

        // Then
        expect(
          sut.toString().indexOf('--header "X-Header: foo'),
          greaterThan(0),
        );
      });

      test('GET request CURL description', () async {
        // Given
        var components = <String>[];
        final sut = await connection.get('get');

        // When
        components = sut.toString().curlComponents;

        // Then
        expect(components[0], equals('curl --location'));
        expect(
          components[1],
          equals('--request GET "https://httpbin.org/get"'),
        );
        expect(
          components.last,
          equals('--header "Accept-Language: ${Platform.localeName};q=1"'),
        );
      });

      test('GET request with custom headers CURL description', () async {
        // Given, When
        final sut = await connection.get(
          'get',
          headers: HTTPHeaders.fromDictionary(const {'X-Header': 'foo'}),
        );

        // Then
        expect(
          sut.toString().indexOf('--header "X-Header: foo'),
          greaterThan(0),
        );
      });

      test('PATCH request CURL description', () async {
        // Given
        var components = <String>[];
        final sut = await connection.patch('patch');

        // When
        components = sut.toString().curlComponents;

        // Then
        expect(components[0], equals('curl --location'));
        expect(
          components[1],
          equals('--request PATCH "https://httpbin.org/patch"'),
        );
        expect(
          components.last,
          equals('--header "Accept-Language: ${Platform.localeName};q=1"'),
        );
      });

      test('PATCH request with custom headers CURL description', () async {
        // Given, When
        final sut = await connection.patch(
          'patch',
          headers: HTTPHeaders.fromDictionary(const {'X-Header': 'foo'}),
        );

        // Then
        expect(
          sut.toString().indexOf('--header "X-Header: foo'),
          greaterThan(0),
        );
      });

      test('PATCH request with parameters CURL description', () async {
        // Given
        var components = <String>[];
        final sut = await connection.patch('patch', parameters: {'foo': 'bar'});

        // When
        components = sut.toString().curlComponents;

        // Then
        expect(components[0], equals('curl --location'));
        expect(
          components[1],
          equals('--request PATCH "https://httpbin.org/patch"'),
        );
        expect(
          components[2],
          equals('--header "Accept-Language: ${Platform.localeName};q=1"'),
        );
        expect(components.last, equals(r'-d "{\"foo\":\"bar\"}"'));
      });

      test('POST request CURL description', () async {
        // Given
        var components = <String>[];
        final sut = await connection.post('post');

        // When
        components = sut.toString().curlComponents;

        // Then
        expect(components[0], equals('curl --location'));
        expect(
          components[1],
          equals('--request POST "https://httpbin.org/post"'),
        );
        expect(
          components.last,
          equals('--header "Accept-Language: ${Platform.localeName};q=1"'),
        );
      });

      test('POST request with custom headers CURL description', () async {
        // Given, When
        final sut = await connection.post(
          'post',
          headers: HTTPHeaders.fromDictionary(const {'X-Header': 'foo'}),
        );

        // Then
        expect(
          sut.toString().indexOf('--header "X-Header: foo'),
          greaterThan(0),
        );
      });

      test('POST request with parameters CURL description', () async {
        // Given
        var components = <String>[];
        final sut = await connection.post('post', parameters: {'foo': 'bar'});

        // When
        components = sut.toString().curlComponents;

        // Then
        expect(components[0], equals('curl --location'));
        expect(
          components[1],
          equals('--request POST "https://httpbin.org/post"'),
        );
        expect(
          components[2],
          equals('--header "Accept-Language: ${Platform.localeName};q=1"'),
        );
        expect(components.last, equals(r'-d "{\"foo\":\"bar\"}"'));
      });

      test('PUT request CURL description', () async {
        // Given
        var components = <String>[];
        final sut = await connection.put('put');

        // When
        components = sut.toString().curlComponents;

        // Then
        expect(components[0], equals('curl --location'));
        expect(
          components[1],
          equals('--request PUT "https://httpbin.org/put"'),
        );
        expect(
          components.last,
          equals('--header "Accept-Language: ${Platform.localeName};q=1"'),
        );
      });

      test('PUT request with custom headers CURL description', () async {
        // Given, When
        final sut = await connection.put(
          'put',
          headers: HTTPHeaders.fromDictionary(const {'X-Header': 'foo'}),
        );

        // Then
        expect(
          sut.toString().indexOf('--header "X-Header: foo'),
          greaterThan(0),
        );
      });

      test('PUT request with parameters CURL description', () async {
        // Given
        var components = <String>[];
        final sut = await connection.put('put', parameters: {'foo': 'bar'});

        // When
        components = sut.toString().curlComponents;

        // Then
        expect(components[0], equals('curl --location'));
        expect(
          components[1],
          equals('--request PUT "https://httpbin.org/put"'),
        );
        expect(
          components[2],
          equals('--header "Accept-Language: ${Platform.localeName};q=1"'),
        );
        expect(components.last, equals(r'-d "{\"foo\":\"bar\"}"'));
      });
    });

    group('.validate()', () {
      test('Validation should pass on acceptable status code', () async {
        // Given
        final acceptableStatusCodes = List.generate(99, (index) => 200 + index);
        final sut = await connection.get('get')
          ..validateAcceptableStatusCodes(acceptableStatusCodes);

        // When
        final response = await sut.responseJSON();

        // Then
        expect(response.result.isSuccess, true);
      });

      test('Validation should fail on Unacceptable status code', () async {
        // Given
        final acceptableStatusCodes = List.generate(99, (index) => 200 + index);
        final sut = await connection.get('get/status/400')
          ..validateAcceptableStatusCodes(acceptableStatusCodes);

        // When
        final response = await sut.responseJSON();

        // Then
        expect(response.result.isFailure, true);
      });

      test('Validation should fail on custom status code', () async {
        // Given
        final sut = await connection.get('get')
          ..validateAcceptableStatusCodes([204]);

        // When
        final response = await sut.responseJSON();

        // Then
        expect(response.result.isFailure, true);
      });

      test('Validation should pass on custom validation', () async {
        // Given
        final sut = await connection.get('get')
          ..customValidation((_, __) => Result.success(null));

        // When
        final response = await sut.responseJSON();

        // Then
        expect(response.result.isSuccess, true);
      });

      test('Validation should fail on custom validation', () async {
        // Given
        final sut = await connection.get('get')
          ..customValidation(
            (_, __) => Result.failure(const RequestCancelledException()),
          );

        // When
        final response = await sut.responseJSON();

        // Then
        expect(response.result.isFailure, true);
      });

      test('Validation should fail on custom validation and error', () async {
        // Given
        final sut = await connection.get('get')
          ..customValidation((_, __) => Result.failure(Exception()));

        // When
        final response = await sut.responseJSON();

        // Then
        expect(
          response.result.failure,
          isA<CustomResponseValidationException>(),
        );
      });

      test('Validation should pass on chained validations', () async {
        // Given
        final sut = await connection.get('get')
          ..validateAcceptableStatusCodes([200])
          ..customValidation((_, __) => Result.success(null));

        // When
        final response = await sut.responseJSON();

        // Then
        expect(response.result.isSuccess, true);
      });

      test('Validation should fail on chained validations', () async {
        // Given
        final sut = await connection.get('get')
          ..validateAcceptableStatusCodes([200])
          ..customValidation(
            (_, __) => Result.failure(const RequestCancelledException()),
          );

        // When
        final response = await sut.responseJSON();

        // Then
        expect(response.result.isFailure, true);
      });

      test('Validation should fail on explicit cancellation', () async {
        // Given
        final sut = await connection.get('get');

        // When
        sut.cancel();

        final response = await sut.responseJSON();

        // Then
        expect(response.result.failure, isA<RequestCancelledException>());
      });

      test('Validation should fail on explicit cancellation', () async {
        // Given
        final sut = await connection.get('get');

        // When
        Future.delayed(const Duration(milliseconds: 5), sut.cancel);
        final response = await sut.responseJSON();

        // Then
        expect(response.result.failure, isA<RequestCancelledException>());
      });
    });
  });
}
