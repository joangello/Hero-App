// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'error_exception.dart';
import 'http_response.dart';
import 'request.dart';
import 'response.dart';
import 'result.dart';
import 'serializer.dart';

/// {@template request_monitor}
/// Abstract class outlining the lifetime events inside the connection package.
/// It includes various events from the lifetime of [Request]
/// and its subclasses.
/// {@endtemplate}
abstract class RequestMonitor {
  /// Event called when a [DataRequest] calls a validation.
  void requestDidValidate(
    /// The request that has been validated.
    DataRequest request, {

    /// The received response.
    required HTTPResponse response,

    /// The received data.
    required List<int>? data,

    /// The validation [Result].
    required Result<void, Exception> result,
  }) {}

  /// Event called when a [DataRequest] calls a [Serializer]
  /// and creates a generic [Response]`.
  void requestDidParseResponse<Value>(
    /// The request that has parsed the response.
    DataRequest request, {

    /// The resulting response.
    required Response<Value, ConnectionException> response,
  }) {}

  /// Called when cancellation is completed.
  void requestDidCancel(Request request) {}

  /// Called when [Request] has been completed.
  void requestDidComplete(Request request) {}

  /// Event called when the attempt to create a request from a [Request] fails.
  void requestDidFailToInitialize(
    /// The request that failed.
    Request request, {

    /// The error that made the [Request] to fail.
    required ConnectionException error,
  }) {}

  /// Called when the initial request has been created.
  void requestDidInitialize(Request request) {}

  /// Called when [Request] has been resumed.
  void requestDidResume(Request request) {}
}

/// {@macro request_monitor}
class CompositeRequestMonitor extends RequestMonitor {
  //#region Initializers

  /// {@macro request_monitor}
  CompositeRequestMonitor(this._monitors);

  //#endregion

  final List<RequestMonitor> _monitors;

  //#region RequestMonitor

  /// Event called when a [DataRequest] calls a validation.
  @override
  void requestDidValidate(
    /// The request that has been validated.
    DataRequest request, {

    /// The received response.
    required HTTPResponse response,

    /// The received data.
    required List<int>? data,

    /// The validation [Result].
    required Result<void, Exception> result,
  }) {
    for (final monitor in _monitors) {
      monitor.requestDidValidate(
        request,
        response: response,
        data: data,
        result: result,
      );
    }
  }

  /// Event called when a [DataRequest] calls a [Serializer]
  /// and creates a generic [Response]`.
  @override
  void requestDidParseResponse<Value>(
    /// The request that has parsed the response.
    DataRequest request, {

    /// The resulting response.
    required Response<Value, ConnectionException> response,
  }) {
    for (final monitor in _monitors) {
      monitor.requestDidParseResponse(request, response: response);
    }
  }

  /// Called when cancellation is completed.
  @override
  void requestDidCancel(Request request) {
    for (final monitor in _monitors) {
      monitor.requestDidCancel(request);
    }
  }

  /// Called when [Request] has been completed.
  @override
  void requestDidComplete(Request request) {
    for (final monitor in _monitors) {
      monitor.requestDidComplete(request);
    }
  }

  /// Event called when the attempt to create a request from a [Request] fails.
  @override
  void requestDidFailToInitialize(
    /// The request that failed.
    Request request, {

    /// The error that made the [Request] to fail.
    required ConnectionException error,
  }) {
    for (final monitor in _monitors) {
      monitor.requestDidFailToInitialize(request, error: error);
    }
  }

  /// Called when the initial request has been created.
  @override
  void requestDidInitialize(Request request) {
    for (final monitor in _monitors) {
      monitor.requestDidInitialize(request);
    }
  }

  /// Called when [Request] has been resumed.
  @override
  void requestDidResume(Request request) {
    for (final monitor in _monitors) {
      monitor.requestDidResume(request);
    }
  }

  //#endregion
}
