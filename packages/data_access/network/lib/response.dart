import 'package:equatable/equatable.dart';

import 'http_response.dart';
import 'result.dart';

/// {@template  heroes_collection_response}
/// A response representing a collection of generic values.
/// {@endtemplate}
class CollectionResponse<T> extends Equatable {
  //#region Initializer

  /// {@macro  heroes_collection_response}
  const CollectionResponse({required this.data});

  /// {@macro  heroes_collection_response}
  factory CollectionResponse.fromJson(
    dynamic json, {
    required T Function(Map<String, dynamic>) to,
  }) {
    final data = <T>[];

    if (json is List) {
      for (final json in json) {
        if (json is Map<String, dynamic>) {
          try {
            data.add(to(json));
            break;
          } catch (e) {
            // ignore error
          }
        }
      }
    }

    return CollectionResponse(data: data);
  }

  //#endregion

  //#region Properties

  /// The list of items in the collection.
  final List<T> data;

  //#endregion

  //#region Equatable

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object> get props => [data];

  //#endregion
}

/// {@template response}
/// An HTTP response where the entire response body is known in advance.
/// {@endtemplate}
class Response<Success, Failure extends Exception> {
  //#region Initializers

  /// {@macro response}
  Response({
    /// The result of response serialization.
    required this.result,

    /// The data returned by the server.
    this.data,

    /// The server's response to the URL request.
    this.response,
  });

  //#endregion

  /// The data returned by the server.
  final List<int>? data;

  /// Returns the associated error value if the result if it is a failure,
  /// `null` otherwise.
  Failure? get error => result.failure;

  /// The server's response to the URL request.
  final HTTPResponse? response;

  /// The result of response serialization.
  final Result<Success, Failure> result;

  /// Returns the associated value of the result if it is a success,
  /// `null` otherwise.
  Success? get value => result.success;

  //#region Instance methods

  /// Returns a new result, mapping any failure value using the given
  /// transformation.
  Response<Success, E> mapError<E extends Exception>(
    E Function(Failure) transform,
  ) {
    return Response(
      data: data,
      response: response,
      result: result.mapError(transform),
    );
  }

  /// Evaluates the specified closure when the result of this [Response] is
  /// a success, passing the unwrapped
  Response<S, Failure> mapSuccess<S>(S Function(Success) transform) {
    return Response(
      data: data,
      response: response,
      result: result.mapSuccess(transform),
    );
  }

  //#endregion
}
