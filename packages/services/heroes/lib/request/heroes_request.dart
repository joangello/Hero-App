import 'package:network/network.dart';

import '../heroes_http_exception.dart';

/// A callback function type used to parse a response into an object of
/// type [T].
///
/// The `ResponseCallback` takes a dynamic input (typically a JSON or other
/// response data) and returns an object of type `T` after parsing.
typedef ResponseCallback<T> = T Function(dynamic);

/// {@template  heroes_data_request}
/// A class that handles various types of data requests, including raw data,
/// JSON, custom parsed responses, and string responses.
///
/// [HeroesDataRequest] wraps the functionality of the underlying [DataRequest]
/// and provides methods to fetch and process the response in different formats.
/// It also handles empty response codes and throws a [HeroesHttpException]
/// in case of failures.
///
/// This class is initialized with a [DataRequest] object, which handles
/// in-memory data downloads and other HTTP operations.
///
/// Example usage:
/// ```dart
/// // Create an instance of DataRequest, representing the HTTP request.
/// final dataRequest = DataRequest(
///   url: "https://api.example.com/data",
///   method: "GET",
///   headers: {
///     'Authorization': 'Bearer token',
///   },
/// );
///
/// // Create an instance of HeroesDataRequest using the DataRequest
/// final request = HeroesDataRequest(dataRequest);
///
/// // Fetch the response as a string
/// try {
///   final responseString = await request.responseString();
///   print("Response as String: $responseString");
/// } catch (BonesHttpException e) {
///   print("Error: ${e.message}");
/// }
///
/// // Fetch the response as JSON
/// try {
///   final jsonResponse = await request.responseJSON();
///   print("Response as JSON: $jsonResponse");
/// } catch (BonesHttpException e) {
///   print("Error: ${e.message}");
/// }
///
/// // Fetch and parse the response as a custom object
/// try {
///   final myCustomObject = await request.responseOf<MyCustomObject>(
///     (json) => MyCustomObject.fromJson(json),
///   );
///   print("Parsed response: ${myCustomObject}");
/// } catch (BonesHttpException e) {
///   print("Error: ${e.message}");
/// }
/// ```
/// {@endtemplate}
class HeroesDataRequest {
  //#region Initializer

  /// {@macro  heroes_data_request}
  const HeroesDataRequest(this.request);

  //#endregion

  //#region Properties

  /// The underlying [DataRequest] which handles in-memory Data download.
  final DataRequest request;

  //#endregion

  //#region Static Properties

  /// The list of empty response codes.
  static const List<int> _emptyResponseCodes = [204, 205];

  //#endregion

  //#region Instance methods

  /// Fetches the response data as a List<int>.
  ///
  /// Sends a request using request.responseData and handles empty response
  /// codes using the predefined response codes. Throws a [HeroesHttpException]
  /// if the request fails.
  Future<List<int>?> responseData() async {
    final response = await request.responseData(
      emptyResponseCodes: _emptyResponseCodes,
    );

    if (response.result.isFailure) {
      throw HeroesHttpException(response.error!, StackTrace.current);
    }

    return response.result.success;
  }

  /// Fetches the response as dynamic JSON.
  ///
  /// Sends a request using request.responseJSON and handles empty response
  /// codes using the predefined response codes. Throws a [HeroesHttpException]
  /// if the request fails.
  Future<dynamic> responseJSON() async {
    final response = await request.responseJSON(
      emptyResponseCodes: _emptyResponseCodes,
    );

    if (response.result.isFailure) {
      throw HeroesHttpException(response.error!, StackTrace.current);
    }

    return response.result.success;
  }

  /// Fetches and parses a response of type [T].
  ///
  /// Sends a request using request.responseOf and parses the response using
  /// the provided fromJson callback. Handles empty response codes using the
  /// predefined response codes. Throws a [HeroesHttpException] if the request
  /// fails.
  Future<T> responseOf<T>(ResponseCallback<T> fromJson) async {
    final response = await request.responseOf(
      fromJson,
      emptyResponseCodes: _emptyResponseCodes,
    );

    if (response.result.isFailure) {
      throw HeroesHttpException(response.error!, StackTrace.current);
    }

    return response.result.success!;
  }

  /// Fetches the response as a `String`.
  ///
  /// Sends a request using request.responseString and handles empty response
  /// codes using the predefined response codes. Throws a [HeroesHttpException]
  /// if the request fails.
  Future<String> responseString() async {
    final response = await request.responseString(
      emptyResponseCodes: _emptyResponseCodes,
    );

    if (response.result.isFailure) {
      throw HeroesHttpException(response.error!, StackTrace.current);
    }

    return response.result.success!;
  }

  //#endregion
}

/// {@template  heroes_upload_request}
/// A specialized request class for handling data upload operations.
///
/// [HeroesUploadRequest] extends [HeroesDataRequest] and inherits all its
/// data-fetching functionalities. It is designed to handle upload requests
/// while still providing access to the response processing methods from the
/// parent class.
///
/// This class is initialized with a [DataRequest] object, which handles
/// in-memory data uploads and downloads.
///
/// Example usage:
/// ```dart
/// final uploadRequest = HeroesUploadRequest(dataRequest);
/// await uploadRequest.responseString();
/// ```
///
/// The class itself doesn't add new functionality, but it's structured to be
/// specialized for upload-specific behaviors in the future.
/// {@endtemplate}
class HeroesUploadRequest extends HeroesDataRequest {
  //#region Initializer

  /// {@macro  heroes_upload_request}
  const HeroesUploadRequest(super.request);

  //#endregion
}
