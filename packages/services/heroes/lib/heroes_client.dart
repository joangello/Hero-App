import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:network/network.dart';
import 'package:token_provider/token_provider.dart';

import 'heroes_http_exception.dart';
import 'request/heroes_request.dart';
import 'retrier/token_retrier.dart';
import 'validator/heroes_client_request_validator.dart';

/// {@template upload_method}
/// Defines the upload methods available when performing file or data uploads.
///
/// [UploadMethod] is an enum representing the HTTP methods typically used
/// for upload operations, such as PATCH, POST, or PUT.
/// {@endtemplate}
enum UploadMethod {
  /// Represents an HTTP PATCH method for partially updating resources.
  patch,

  /// Represents an HTTP POST method for creating new resources.
  post,

  /// Represents an HTTP PUT method for fully replacing resources.
  put;

  //#region Computed Properties

  /// Maps the [UploadMethod] to its corresponding [HTTPMethod].
  ///
  /// This is a private getter intended for internal usage when
  /// an [UploadMethod] needs to be converted to the general [HTTPMethod] enum.
  HTTPMethod get _httpMethod {
    return switch (this) {
      UploadMethod.patch => HTTPMethod.patch,
      UploadMethod.post => HTTPMethod.post,
      UploadMethod.put => HTTPMethod.put,
    };
  }

  //#endregion
}

/// {@template media_file}
/// A class representing a file to be uploaded, including its MIME type, file
/// path, and optional name.
///
/// The `MediaFile` class is designed to handle various types of files
/// (e.g., JPEG, PNG, PDF) for uploading
/// via HTTP requests. It contains factory constructors for common file types,
/// automatically setting the appropriate MIME type based on the file format.
/// The file's path is required, while the file's name is optional.
///
/// ### Example usage:
/// ```dart
/// Creating a JPEG media file for upload
/// final jpegFile = MediaFile.jpeg(
///   path: '/path/to/image.jpeg',
///   name: 'image.jpeg',
/// );
///
/// Creating a PDF media file for upload
/// final pdfFile = MediaFile.pdf(
///   path: '/path/to/document.pdf',
/// );
///
/// The file can then be used with the upload method of HeroesClient:
/// final response = await client.upload('/upload-endpoint', file: jpegFile);
/// ```
///
/// This class also extends `Equatable`, allowing for easy comparison between
/// two [MediaFile] objects.
/// {@endtemplate}
class MediaFile extends Equatable {
  //#region Initializers

  /// {@macro media_file}
  const MediaFile._({
    /// The bytes of the file.
    required this.data,

    /// The underlying mime type.
    required this.mimeType,

    /// The name of the file.
    required this.name,
  });

  /// {@macro media_file}
  factory MediaFile.jpeg({
    /// The bytes of the file.
    required Uint8List data,

    /// The name of the file.
    required String name,
  }) {
    return MediaFile._(
      data: data,
      mimeType: MultiPartFormMimeType.jpeg(),
      name: name,
    );
  }

  /// {@macro media_file}
  factory MediaFile.pdf({
    /// The bytes of the file.
    required Uint8List data,

    /// The name of the file.
    required String name,
  }) {
    return MediaFile._(
      data: data,
      mimeType: MultiPartFormMimeType.pdf(),
      name: name,
    );
  }

  /// {@macro media_file}
  factory MediaFile.png({
    /// The bytes of the file.
    required Uint8List data,

    /// The name of the file.
    required String name,
  }) {
    return MediaFile._(
      data: data,
      mimeType: MultiPartFormMimeType.png(),
      name: name,
    );
  }

  //#endregion

  /// The bytes of the file.
  final Uint8List data;

  /// The underlying mime type.
  final MultiPartFormMimeType mimeType;

  /// The name of the file.
  final String name;

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object?> get props => [data, mimeType, name];
}

/// {@template Heroes_client}
/// A client class for managing HTTP requests with token-based authentication
/// and retries.
///
/// [HeroesClient] handles various HTTP request types
/// (GET, POST, PUT, PATCH, DELETE, etc.) with optional token-based
/// authentication. It uses an [HTTPApiClient] to send requests and can
/// automatically handle token refreshing through a [TokenRetrier].
///
/// This class allows for sending requests with various methods, as well as
/// uploading files.
///
/// ### Example usage:
/// ```dart
/// Initialize the client with the base API URL and token provider.
/// final client = HeroesClient(
///   url: 'https://api.example.com',
///   tokenProvider: MyTokenProvider(),
/// );
///
/// Send a GET request
/// final response = await client.get('/user');
/// final userJson = await response.responseJSON();
/// print('User data: $userJson');
///
/// Send a POST request
/// final response = await client.post('/login', parameters: {
///   'username': 'john',
///   'password': 'password123',
/// });
/// final loginData = await response.responseJSON();
/// print('Login response: $loginData');
/// ```
///
/// This class also handles file uploads and provides authenticated clients
/// through its `authenticated()` method.
///
/// ### Features:
/// - Token-based authentication and automatic token refreshing.
/// - Support for GET, POST, PUT, PATCH, DELETE requests.
/// - File upload functionality.
/// - Custom headers and parameter handling.
/// {@endtemplate}
class HeroesClient {
  //#region Initializers

  /// {@macro Heroes_client}
  HeroesClient({
    /// The base url for the API.
    required String url,

    /// The provider of tokens for authenticated requests.
    required this.tokenProvider,

    /// A retrier that acts as a filter to refresh the token if the
    /// current token when is invalid.
    TokenRetrier? tokenRetrier,
  }) {
    final retrier = tokenRetrier ?? JWTTokenRetrier(tokenProvider);
    final interceptor = Interceptor(retriers: [retrier]);

    apiClient = HTTPApiClient(url, interceptor: interceptor);
  }

  /// {@macro Heroes_client}
  HeroesClient._({
    /// The underlying [HTTPApiClient].
    required this.apiClient,

    /// The provider of tokens for authenticated requests.
    required this.tokenProvider,
  });

  /// {@macro Heroes_client}
  @visibleForTesting
  factory HeroesClient.client({
    /// The underlying [HTTPApiClient].
    required HTTPApiClient apiClient,

    /// The provider of tokens for authenticated requests.
    required TokenProvider tokenProvider,
  }) => HeroesClient._(apiClient: apiClient, tokenProvider: tokenProvider);

  //#endregion

  //#region Lazy Properties

  /// The underlying [HTTPApiClient].
  late final HTTPApiClient apiClient;

  //#endregion

  //#region Properties

  /// The default headers of the client.
  @visibleForTesting
  final HTTPHeaders headers = HTTPHeaders.defaultHeaders();

  /// The provider of tokens for authenticated requests.
  final TokenProvider tokenProvider;

  //#endregion

  //#region Computed Properties

  /// The base url for the API.
  String get url => apiClient.baseUrl;

  //#endregion

  //#region Instance methods

  /// Applies the authorization header from the session.
  Future<HeroesClient> authenticated() async {
    final authToken = await tokenProvider.retrieveToken();

    if (authToken == null) {
      throw HeroesHttpException(
        'Attempt to create an authenticated http client',
        StackTrace.current,
      );
    }

    final authenticatedClient = HeroesClient._(
      apiClient: apiClient,
      tokenProvider: tokenProvider,
    )..headers.append(HTTPHeader.bearerToken(authToken.idToken));

    for (final header in headers) {
      authenticatedClient.setHeader(name: header.name, header: header.value);
    }

    return authenticatedClient;
  }

  /// Sends a DELETE request to the specified path with optional headers and
  /// body parameters.
  ///
  /// This function creates a new [HeroesDataRequest] to handle the DELETE
  /// request. It allows you to include optional headers and body parameters as
  /// part of the request. The request is asynchronous and returns a
  /// [HeroesDataRequest] object to manage the response.
  Future<HeroesDataRequest> delete(
    /// The path for the [Request].
    String path, {

    /// The headers for the [Request].
    ///
    /// null by default.
    Map<String, String>? headers,

    /// The <String, dynamic> value to be encoded into the [Request].
    ///
    /// null by default.
    Map<String, dynamic>? parameters,
  }) {
    return _request(
      path,
      method: HTTPMethod.delete,
      headers: headers,
      parameters: parameters,
    );
  }

  /// Sends a GET request to the specified path with optional headers and
  /// query parameters.
  ///
  /// This function creates a new [HeroesDataRequest] to handle the GET request.
  /// Query parameters can be passed as part of the request, and optional
  /// headers can be included. The request is asynchronous and returns a
  /// [HeroesDataRequest] object to manage the response.
  Future<HeroesDataRequest> get(
    /// The path for the [Request].
    String path, {

    /// The headers for the [Request].
    ///
    /// null by default.
    Map<String, String>? headers,

    /// The <String, dynamic> value to be encoded into the [Request].
    ///
    /// null by default.
    Map<String, dynamic>? parameters,
  }) {
    return _request(
      path,
      method: HTTPMethod.get,
      headers: headers,
      parameters: parameters,
    );
  }

  /// Sends a PATCH request to the specified path with the provided parameters
  /// and optional headers.
  ///
  /// This function creates a new [HeroesDataRequest] to handle the PATCH
  /// request. The parameters are encoded into the request body as JSON, and
  /// optional headers can be included. The request is asynchronous and returns
  /// a [HeroesDataRequest] object to manage the response.
  Future<HeroesDataRequest> patch(
    /// The path for the [Request].
    String path, {

    /// The <String, dynamic> value to be encoded into the [Request].
    required Map<String, dynamic> parameters,

    /// The headers for the [Request].
    ///
    /// null by default.
    Map<String, String>? headers,
  }) {
    return _request(
      path,
      method: HTTPMethod.patch,
      headers: headers,
      parameters: parameters,
    );
  }

  /// Sends a POST request to the specified path with the provided parameters
  /// and optional headers.
  ///
  /// This function creates a new [HeroesDataRequest] to handle the POST
  /// request. The parameters are encoded into the request body as JSON, and
  /// optional headers can be included. The request is asynchronous and returns
  /// a [HeroesDataRequest] object to manage the response.
  Future<HeroesDataRequest> post(
    /// The path for the [Request].
    String path, {

    /// The <String, dynamic> value to be encoded into the [Request].
    required Map<String, dynamic> parameters,

    /// The headers for the [Request].
    ///
    /// null by default.
    Map<String, String>? headers,
  }) {
    return _request(
      path,
      method: HTTPMethod.post,
      headers: headers,
      parameters: parameters,
    );
  }

  /// Sends a PUT request to the specified path with the provided parameters
  /// and optional headers.
  ///
  /// This function creates a new [HeroesDataRequest] to handle the PUT request.
  /// The parameters are encoded into the request body as JSON, and optional
  /// headers can be included. The request is asynchronous and returns a
  /// [HeroesDataRequest] object to manage the response.
  Future<HeroesDataRequest> put(
    /// The path for the [Request].
    String path, {

    /// The <String, dynamic> value to be encoded into the [Request].
    required Map<String, dynamic> parameters,

    /// The headers for the [Request].
    ///
    /// null by default.
    Map<String, String>? headers,
  }) {
    return _request(
      path,
      method: HTTPMethod.put,
      headers: headers,
      parameters: parameters,
    );
  }

  /// Case-insensitively updates or appends a headers into the instance
  /// using the provided header and key.
  void setHeader({
    /// The name of the header.
    required String name,

    /// The value of the header.
    required String header,
  }) {
    headers.setHeader(name: name, header: header);
  }

  /// Uploads a [MediaFile] to the specified path using the provided HTTP method
  /// and optional headers.
  ///
  /// This function creates a new [HeroesDataRequest] to handle the upload
  /// process. It supports different HTTP methods, with POST being the
  /// default, and allows custom headers to be passed in. The upload operation
  /// is asynchronous and returns a [HeroesDataRequest] object to manage the
  /// response.
  Future<HeroesDataRequest> upload(
    /// The path for the [Request].
    String path, {

    /// The [MediaFile] to upload.
    required MediaFile file,

    /// The method for the [Request].
    UploadMethod method = UploadMethod.post,

    /// The headers for the [Request].
    Map<String, String>? headers,
  }) async {
    final allHeaders = this.headers + HTTPHeaders.fromDictionary(headers ?? {});
    final multiPartFormFile = MultiPartFormFile(
      data: file.data,
      mimeType: file.mimeType,
      name: file.name,
    );

    final request =
        await apiClient.upload(
            path,
            headers: allHeaders,
            method: method._httpMethod,
            file: multiPartFormFile,
          )
          ..customValidation(HeroesClientRequestValidator.validate)
          ..validate();

    return HeroesUploadRequest(request);
  }

  //#endregion

  //#region Private methods

  Future<HeroesDataRequest> _request(
    String path, {
    required HTTPMethod method,
    Map<String, String>? headers,
    Map<String, dynamic>? parameters,
  }) async {
    final encoder =
        [HTTPMethod.patch, HTTPMethod.post, HTTPMethod.put].contains(method)
        ? JSONParameterEncoder()
        : URLParameterEncoder();

    final request =
        await apiClient.request(
            path,
            encoder: encoder,
            method: method,
            parameters: parameters,
            headers: this.headers + HTTPHeaders.fromDictionary(headers ?? {}),
          )
          ..customValidation(HeroesClientRequestValidator.validate)
          ..validate();

    return HeroesDataRequest(request);
  }

  //#endregion
}
