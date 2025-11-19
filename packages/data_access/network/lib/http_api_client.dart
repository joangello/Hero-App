// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'dart:async';
import 'dart:developer';

import 'package:dio/dio.dart' as dio;
import 'package:flutter/foundation.dart';
import 'package:http_parser/http_parser.dart';

import 'package:synchronized/synchronized.dart';

import 'encoder.dart';
import 'error_exception.dart';
import 'http_headers.dart';
import 'interceptor.dart';
import 'multi_part_form_file.dart';
import 'request.dart';
import 'request_monitor.dart';

/// {@template api_client}
/// A client that prepares an http client to communicate with a remote server.
/// {@endtemplate}
abstract class ApiClient {
  /// The base url used accross [Request]s.
  String get baseUrl;

  /// Sends an HTTP DELETE request.
  ///
  /// The HTTP method is set to DELETE and the [path]
  /// (including a possible query throughout the [parameters]) to use with the
  /// url, the [headers] to be added to the request and a [interceptor] to
  /// observe the request lifecycle.
  ///
  ///
  /// For more fine-grained control over the request, use [request] instead.
  Future<DataRequest> delete(
    /// The path for the [Request].
    String path, {

    /// The [Encoder] to be used to encode the parameters value
    /// into the [Request].
    ///
    /// null by default.
    Encoder? encoder,

    /// The [HTTPHeaders] value to be added to the [Request].
    ///
    /// null by default.
    HTTPHeaders? headers,

    /// The [RequestInterceptor] value to be used by the returned [DataRequest].
    ///
    /// null by default.
    RequestInterceptor? interceptor,

    /// The <String, dynamic> value to be encoded into the [Request].
    ///
    /// null by default.
    Map<String, dynamic>? parameters,
  });

  /// Sends an HTTP GET request.
  ///
  /// The HTTP method is set to GET and the [path]
  /// (including a possible query throughout the [parameters]) to use with the
  /// url, the [headers] to be added to the request and a [interceptor] to
  /// observe the request lifecycle.
  ///
  ///
  /// For more fine-grained control over the request, use [request] instead.
  Future<DataRequest> get(
    /// The path for the [Request].
    String path, {

    /// The [Encoder] to be used to encode the parameters value
    /// into the [Request].
    ///
    /// null by default.
    Encoder? encoder,

    /// The [HTTPHeaders] value to be added to the [Request].
    ///
    /// null by default.
    HTTPHeaders? headers,

    /// The [RequestInterceptor] value to be used by the returned [DataRequest].
    ///
    /// null by default.
    RequestInterceptor? interceptor,

    /// The <String, dynamic> value to be encoded into the [Request].
    ///
    /// null by default.
    Map<String, dynamic>? parameters,
  });

  /// Sends an HTTP PATCH request.
  ///
  /// The HTTP method is set to PATCH and the [path]
  /// (including a possible query throughout the [parameters]) to use with the
  /// url, the [headers] to be added to the request and a [interceptor] to
  /// observe the request lifecycle.
  ///
  ///
  /// For more fine-grained control over the request, use [request] instead.
  Future<DataRequest> patch(
    /// The path for the [Request].
    String path, {

    /// The [Encoder] to be used to encode the parameters value
    /// into the [Request].
    ///
    /// null by default.
    Encoder? encoder,

    /// The [HTTPHeaders] value to be added to the [Request].
    ///
    /// null by default.
    HTTPHeaders? headers,

    /// The [RequestInterceptor] value to be used by the returned [DataRequest].
    ///
    /// null by default.
    RequestInterceptor? interceptor,

    /// The <String, dynamic> value to be encoded into the [Request].
    ///
    /// null by default.
    Map<String, dynamic>? parameters,
  });

  /// Sends an HTTP POST request.
  ///
  /// The HTTP method is set to POST and the [path]
  /// (including a possible query throughout the [parameters]) to use with the
  /// url, the [headers] to be added to the request and a [interceptor] to
  /// observe the request lifecycle.
  ///
  ///
  /// For more fine-grained control over the request, use [request] instead.
  Future<DataRequest> post(
    /// The path for the [Request].
    String path, {

    /// The [Encoder] to be used to encode the parameters value
    /// into the [Request].
    ///
    /// null by default.
    Encoder? encoder,

    /// The [HTTPHeaders] value to be added to the [Request].
    ///
    /// null by default.
    HTTPHeaders? headers,

    /// The [RequestInterceptor] value to be used by the returned [DataRequest].
    ///
    /// null by default.
    RequestInterceptor? interceptor,

    /// The <String, dynamic> value to be encoded into the [Request].
    ///
    /// null by default.
    Map<String, dynamic>? parameters,
  });

  /// Sends an HTTP PUT request.
  ///
  /// The HTTP method is set to PUT and the [path]
  /// (including a possible query throughout the [parameters]) to use with the
  /// url, the [headers] to be added to the request and a [interceptor] to
  /// observe the request lifecycle.
  ///
  ///
  /// For more fine-grained control over the request, use [request] instead.
  Future<DataRequest> put(
    /// The path for the [Request].
    String path, {

    /// The [Encoder] to be used to encode the parameters value
    /// into the [Request].
    ///
    /// null by default.
    Encoder? encoder,

    /// The [HTTPHeaders] value to be added to the [Request].
    ///
    /// null by default.
    HTTPHeaders? headers,

    /// The [RequestInterceptor] value to be used by the returned [DataRequest].
    ///
    /// null by default.
    RequestInterceptor? interceptor,

    /// The <String, dynamic> value to be encoded into the [Request].
    ///
    /// null by default.
    Map<String, dynamic>? parameters,
  });

  /// Sends the configured request with options.
  ///
  /// The HTTP method is specified in [method] and the path to use in the url in
  /// [path] including a possible body or query parameters throughout
  /// the [parameters], the [headers] to be added to the request and
  /// a [interceptor] to observe the request lifecycle.
  Future<DataRequest> request(
    /// The path for the [Request].
    String path, {

    /// The [HTTPMethod] for the [Request].
    required HTTPMethod method,

    /// The [Encoder] to be used to encode the parameters value
    /// into the [Request].
    ///
    /// null by default.
    Encoder? encoder,

    /// The [HTTPHeaders] value to be added to the [Request].
    ///
    /// null by default.
    HTTPHeaders? headers,

    /// The [RequestInterceptor] value to be used by the returned [DataRequest].
    ///
    /// null by default.
    RequestInterceptor? interceptor,

    /// The <String, dynamic> value to be encoded into the [Request].
    ///
    /// null by default.
    Map<String, dynamic>? parameters,
  });

  /// Creates an [UploadRequest] for the prebuilt [MultiPartFormFile]
  /// value and [RequestInterceptor].
  ///
  /// Returns a new [UploadRequest] instance.
  Future<UploadRequest> upload(
    /// The path for the [Request].
    String path, {

    /// The [HTTPMethod] for the [Request].
    required HTTPMethod method,

    /// The [MultiPartFormFile] to upload.
    required MultiPartFormFile file,

    /// The [HTTPHeaders] value to be added to the [Request].
    ///
    /// null by default.
    HTTPHeaders? headers,

    /// The [RequestInterceptor] value to be used by the returned [DataRequest].
    ///
    /// null by default.
    RequestInterceptor? interceptor,
  });

  /// Sets the new header into the connection.
  void setHeader(HTTPHeader header);
}

/// {@macro api_client}
class HTTPApiClient implements ApiClient, RequestDelegate {
  //#region Initializers

  /// {@macro api_client}
  HTTPApiClient(
    /// The base url for the [HTTPApiClient].
    String url, {

    /// The [RequestInterceptor] value to be used along with the [Request]s.
    this.interceptor,

    /// The [RequestMonitor]s to be used to track the [Request]s lifecycles.
    ///
    /// empty by default.
    List<RequestMonitor> monitors = const [],
  }) : monitor = CompositeRequestMonitor(monitors),
       _client = dio.Dio(dio.BaseOptions(baseUrl: url));

  /// {@macro connection}
  @visibleForTesting
  HTTPApiClient.manager({
    /// The underlying [dio.Dio] client that prepares the requests.
    required dio.Dio client,

    /// The [RequestInterceptor] value to be used along with the [Request]s.
    this.interceptor,

    /// The [RequestMonitor]s to be used to track the [Request]s lifecycles.
    ///
    /// empty by default.
    List<RequestMonitor> monitors = const [],
  }) : monitor = CompositeRequestMonitor(monitors),
       _client = client;

  //endregion

  /// The underlying [dio.Dio] client that prepares the requests.
  final dio.Dio _client;

  /// A required [Lock] instance to ensure thread-safe access to shared
  /// resources.
  final _lock = Lock();

  /// The running [Request]s.
  final List<Request> _requests = [];

  /// The default [HTTPHeaders] to add in each request.
  final HTTPHeaders _headers = HTTPHeaders.defaultHeaders();

  /// The base url used accross [Request]s.
  @override
  String get baseUrl => _client.options.baseUrl;

  /// [CompositeRequestMonitor] used to compose defaultEventMonitors
  /// and any passed [RequestMonitor]s.
  final CompositeRequestMonitor monitor;

  /// [RequestInterceptor] used for all [Request]´s created by the instance.
  final RequestInterceptor? interceptor;

  //#region Connection

  /// Sends an HTTP DELETE request.
  ///
  /// The HTTP method is set to DELETE and the [path]
  /// (including a possible query throughout the [parameters]) to use with the
  /// url, the [headers] to be added to the request and a [interceptor] to
  /// observe the request lifecycle.
  ///
  ///
  /// For more fine-grained control over the request, use [request] instead.
  @override
  Future<DataRequest> delete(
    /// The path for the [Request].
    String path, {

    /// The [Encoder] to be used to encode the parameters value
    /// into the [Request].
    Encoder? encoder,

    /// The [HTTPHeaders] value to be added to the [Request].
    ///
    /// null by default.
    HTTPHeaders? headers,

    /// The [RequestInterceptor] value to be used by the returned [DataRequest].
    ///
    /// null by default.
    RequestInterceptor? interceptor,

    /// The <String, dynamic> value to be encoded into the [Request].
    ///
    /// null by default.
    Map<String, dynamic>? parameters,
  }) {
    return request(
      path,
      encoder: encoder,
      headers: headers,
      interceptor: interceptor,
      method: HTTPMethod.delete,
      parameters: parameters,
    );
  }

  /// Sends an HTTP GET request.
  ///
  /// The HTTP method is set to GET and the [path]
  /// (including a possible query throughout the [parameters]) to use with the
  /// url, the [headers] to be added to the request and a [interceptor] to
  /// observe the request lifecycle.
  ///
  ///
  /// For more fine-grained control over the request, use [request] instead.
  @override
  Future<DataRequest> get(
    /// The path for the [Request].
    String path, {

    /// The [Encoder] to be used to encode the parameters value
    /// into the [Request].
    ///
    /// null by default.
    Encoder? encoder,

    /// The [HTTPHeaders] value to be added to the [Request].
    ///
    /// null by default.
    HTTPHeaders? headers,

    /// The [RequestInterceptor] value to be used by the returned [DataRequest].
    ///
    /// null by default.
    RequestInterceptor? interceptor,

    /// The <String, dynamic> value to be encoded into the [Request].
    ///
    /// null by default.
    Map<String, dynamic>? parameters,
  }) {
    return request(
      path,
      encoder: encoder,
      headers: headers,
      interceptor: interceptor,
      method: HTTPMethod.get,
      parameters: parameters,
    );
  }

  /// Sends an HTTP PATCH request.
  ///
  /// The HTTP method is set to PATCH and the [path]
  /// (including a possible query throughout the [parameters]) to use with the
  /// url, the [headers] to be added to the request and a [interceptor] to
  /// observe the request lifecycle.
  ///
  ///
  /// For more fine-grained control over the request, use [request] instead.
  @override
  Future<DataRequest> patch(
    /// The path for the [Request].
    String path, {

    /// The [Encoder] to be used to encode the parameters value
    /// into the [Request].
    Encoder? encoder,

    /// The [HTTPHeaders] value to be added to the [Request].
    ///
    /// null by default.
    HTTPHeaders? headers,

    /// The [RequestInterceptor] value to be used by the returned [DataRequest].
    ///
    /// null by default.
    RequestInterceptor? interceptor,

    /// The <String, dynamic> value to be encoded into the [Request].
    ///
    /// null by default.
    Map<String, dynamic>? parameters,
  }) {
    return request(
      path,
      encoder: encoder,
      headers: headers,
      interceptor: interceptor,
      method: HTTPMethod.patch,
      parameters: parameters,
    );
  }

  /// Sends an HTTP POST request.
  ///
  /// The HTTP method is set to POST and the [path]
  /// (including a possible query throughout the [parameters]) to use with the
  /// url, the [headers] to be added to the request and a [interceptor] to
  /// observe the request lifecycle.
  ///
  ///
  /// For more fine-grained control over the request, use [request] instead.
  @override
  Future<DataRequest> post(
    /// The path for the [Request].
    String path, {

    /// The [Encoder] to be used to encode the parameters value
    /// into the [Request].
    ///
    /// null by default.
    Encoder? encoder,

    /// The [HTTPHeaders] value to be added to the [Request].
    ///
    /// null by default.
    HTTPHeaders? headers,

    /// The [RequestInterceptor] value to be used by the returned [DataRequest].
    ///
    /// null by default.
    RequestInterceptor? interceptor,

    /// The <String, dynamic> value to be encoded into the [Request].
    ///
    /// null by default.
    Map<String, dynamic>? parameters,
  }) {
    return request(
      path,
      encoder: encoder,
      headers: headers,
      interceptor: interceptor,
      method: HTTPMethod.post,
      parameters: parameters,
    );
  }

  /// Sends an HTTP PUT request.
  ///
  /// The HTTP method is set to PUT and the [path]
  /// (including a possible query throughout the [parameters]) to use with the
  /// url, the [headers] to be added to the request and a [interceptor] to
  /// observe the request lifecycle.
  ///
  ///
  /// For more fine-grained control over the request, use [request] instead.
  @override
  Future<DataRequest> put(
    /// The path for the [Request].
    String path, {

    /// The [Encoder] to be used to encode the parameters value
    /// into the [Request].
    ///
    /// null by default.
    Encoder? encoder,

    /// The [HTTPHeaders] value to be added to the [Request].
    ///
    /// null by default.
    HTTPHeaders? headers,

    /// The [RequestInterceptor] value to be used by the returned [DataRequest].
    ///
    /// null by default.
    RequestInterceptor? interceptor,

    /// The <String, dynamic> value to be encoded into the [Request].
    ///
    /// null by default.
    Map<String, dynamic>? parameters,
  }) {
    return request(
      path,
      encoder: encoder,
      headers: headers,
      interceptor: interceptor,
      method: HTTPMethod.put,
      parameters: parameters,
    );
  }

  /// Sends the configured request with options.
  ///
  /// The HTTP method is specified in [method] and the path to use in the url in
  /// [path] including a possible body or query parameters throughout
  /// the [parameters], the [headers] to be added to the request and
  /// a [interceptor] to observe the request lifecycle.
  @override
  Future<DataRequest> request(
    /// The path for the [Request].
    String path, {

    /// The [HTTPMethod] for the [Request].
    required HTTPMethod method,

    /// The [Encoder] to be used to encode the parameters value
    /// into the [Request].
    ///
    /// null by default.
    Encoder? encoder,

    /// The [HTTPHeaders] value to be added to the [Request].
    ///
    /// null by default.
    HTTPHeaders? headers,

    /// The [RequestInterceptor] value to be used by the returned [DataRequest].
    ///
    /// null by default.
    RequestInterceptor? interceptor,

    /// The <String, dynamic> value to be encoded into the [Request].
    ///
    /// null by default.
    Map<String, dynamic>? parameters,
  }) async {
    final request = DataRequest(
      delegate: this,
      headers: (headers ?? HTTPHeaders()) + _headers,
      method: method,
      url: Uri.parse('${_client.options.baseUrl}/$path'),
      interceptor: interceptor,
      monitor: monitor,
    );

    final effectiveEncoder =
        encoder ??
        (Destination.methodDependent.encodesParametersInURL(method)
            ? URLParameterEncoder()
            : JSONParameterEncoder());

    try {
      await effectiveEncoder.encode(request, parameters: parameters);

      final existingRequest = await _lock.synchronized(() {
        if (_requests.contains(request)) {
          return _requests.firstWhere((e) => e == request);
        }
      });

      if (existingRequest != null) {
        return existingRequest as DataRequest;
      }

      await _prepareRequest(request, interceptor: interceptor);

      log('request ready $request');
    } catch (error) {
      final wrappedError = error is ConnectionException
          ? error
          : CreateURLRequestException(error: error);

      request.didFailToCreateURLRequest(wrappedError);

      unawaited(request.resume());
    }

    return request;
  }

  /// Creates an [UploadRequest] for the prebuilt [MultiPartFormFile]
  /// value and [RequestInterceptor].
  ///
  /// Returns a new [UploadRequest] instance.
  @override
  Future<UploadRequest> upload(
    /// The path for the [Request].
    String path, {

    /// The [HTTPMethod] for the [Request].
    required HTTPMethod method,

    /// The [MultiPartFormFile] to upload.
    required MultiPartFormFile file,

    /// The [HTTPHeaders] value to be added to the [Request].
    ///
    /// null by default.
    HTTPHeaders? headers,

    /// The [RequestInterceptor] value to be used by the returned [DataRequest].
    ///
    /// null by default.
    RequestInterceptor? interceptor,
  }) async {
    final uploadRequest = UploadRequest(
      method: method,
      url: Uri.parse('$baseUrl/$path'),
      headers: (headers ?? HTTPHeaders()) + _headers,
    );

    await _prepareUploadRequest(
      uploadRequest,
      file: file,
      interceptor: interceptor,
    );

    log('request ready $uploadRequest');
    return uploadRequest;
  }

  /// Sets the new header into the connection.
  @override
  void setHeader(HTTPHeader header) {
    _headers.append(header);
  }

  //#endregion

  //#region RequestDelegate

  /// Called when the request has been completed.
  @override
  Future<void> requestDidComplete(Request request) async {
    await _lock.synchronized(() {
      _requests.remove(request);
    });
  }

  /// Asynchronously ask the delegate whether a [Request] will be retried.
  @override
  Future<RetryResult> retryResult({
    /// The request to be retried.
    required Request request,

    /// The error that made the request to fail.
    required ConnectionException error,
  }) async {
    final retrier = _retrierForRequest(request);

    if (retrier == null) return RetryResult.doNotRetry();

    try {
      final retryResult = await retrier.retry(
        request,
        apiClient: this,
        error: error,
      );

      if (retryResult.error == null) return retryResult;

      final retryError = RequestRetryFailed(error: retryResult.error);
      return RetryResult.doNotRetry(error: retryError);
    } catch (e) {
      return RetryResult.doNotRetry(error: error);
    }
  }

  /// Asynchronously retry the `Request`.
  @override
  Future<void> retryRequest({
    /// The request to be retried.
    required Request request,

    /// A delay for the next retry attempt.
    required Duration delay,
  }) async {
    await Future<void>.delayed(delay);

    if (request.state == RequestState.cancelled) return;

    request.prepareForRetry();
    await _prepareRequest(request);
  }

  //#endregion

  //#region Private methods

  void _didCreateURLRequest(
    Future<dio.Response<Uint8List>> clientRequest, {
    required Request request,
  }) {
    if (request.state == RequestState.cancelled) {
      return;
    }

    _requests.add(request);
    request.didCreateRequest(clientRequest);
  }

  Future<void> _interceptRequest(
    Request request, {
    required RequestInterceptor? interceptor,
  }) async {
    final requestIterceptor = _interceptorWith(interceptor);

    if (requestIterceptor != null) {
      await requestIterceptor.intercept(request);
    }
  }

  RequestInterceptor? _interceptorWith(RequestInterceptor? requestInterceptor) {
    if (requestInterceptor != null && interceptor != null) {
      return Interceptor(interceptors: [requestInterceptor, interceptor!]);
    }

    return requestInterceptor ?? interceptor;
  }

  Future<void> _prepareRequest(
    Request request, {
    RequestInterceptor? interceptor,
  }) async {
    try {
      await _interceptRequest(request, interceptor: interceptor);

      final options = dio.Options(
        method: request.method.rawValue,
        headers: request.headers?.dictionary,
        responseType: dio.ResponseType.bytes,
      );

      final clientRequest = _client.requestUri<Uint8List>(
        request.absoluteUrl,
        data: request is DataRequest ? request.body : null,
        options: options,
      );

      _didCreateURLRequest(clientRequest, request: request);
    } catch (error) {
      final wrappedError = error is ConnectionException
          ? error
          : CreateURLRequestException(error: error);

      request.didFailToCreateURLRequest(wrappedError);

      await request.resume();
    }
  }

  Future<void> _prepareUploadRequest(
    UploadRequest request, {
    required MultiPartFormFile file,
    RequestInterceptor? interceptor,
  }) async {
    try {
      await _interceptRequest(interceptor: interceptor, request);

      final multipartFile = dio.MultipartFile.fromBytes(
        file.data,
        filename: file.name,
        contentType: MediaType(file.mimeType.type, file.mimeType.subType),
      );

      final data = dio.FormData.fromMap({'file': multipartFile});
      final options = dio.Options(
        method: request.method.rawValue,
        headers: request.headers?.dictionary,
        responseType: dio.ResponseType.bytes,
      );

      final clientRequest = _client.requestUri<Uint8List>(
        request.url,
        data: data,
        options: options,
      );

      _didCreateURLRequest(clientRequest, request: request);
    } catch (error) {
      final wrappedError = error is ConnectionException
          ? error
          : CreateURLRequestException(error: error);

      request.didFailToCreateURLRequest(wrappedError);

      await request.resume();
    }
  }

  RequestRetrier? _retrierForRequest(Request request) {
    if (interceptor != null && request.interceptor != null) {
      return Interceptor(retriers: [request.interceptor!, interceptor!]);
    }

    return request.interceptor ?? interceptor;
  }

  //#endregion
}
