import 'dart:async';

import 'package:network/network.dart';
import 'package:token_provider/token_provider.dart';

/// {@template bearer_token_refresher}
/// A retrier that acts as a filter to refresh the token if the
/// current token when is invalid.
/// {@endtemplate}
abstract class TokenRetrier extends RequestRetrier {
  /// Send a request to the provider to refresh the token.
  ///
  /// Throws an error if something fails otherwise the new
  /// token.
  Future<AuthToken> refreshToken();
}

/// {@template jwt_token_retrier}
/// A custom retrier that acts as a filter to refresh the token if the
/// current token when is invalid.
///
/// If the token is not longer valid this retrier will perform the refresh.
/// {@endtemplate}
class JWTTokenRetrier extends TokenRetrier {
  //#region Initializers

  /// {@macro jwt_token_retrier}
  JWTTokenRetrier(this._tokenProvider, {this.maximunRetries = 3});

  //#endregion

  /// The future that will be completed when the token is refreshed.
  Completer<AuthToken>? _completer;

  /// The class responsible for managing authentication tokens for users.
  final TokenProvider _tokenProvider;

  /// The maximum number of retries.
  final int maximunRetries;

  //#region RequestInterceptor

  /// Determines whether the [Request] should be retried by calling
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
    if (request.retryCount >= maximunRetries) {
      return RetryResult.doNotRetry();
    }

    if (request.response == null) return RetryResult.doNotRetry();

    if (request.response!.statusCode == 401 &&
        request.headers?.headerForKey('Authorization') != null) {
      try {
        final authToken = await refreshToken();
        request.headers?.append(HTTPHeader.bearerToken(authToken.idToken));

        return RetryResult.retry();
      } on Exception catch (error) {
        return RetryResult.doNotRetry(error: error);
      }
    }

    if (request.response!.statusCode >= 500 &&
        request.response!.statusCode <= 599) {
      return RetryResult.retry();
    }

    return RetryResult.doNotRetry();
  }

  //#endregion

  //#region TokenRetrier

  @override
  Future<AuthToken> refreshToken() {
    if (_completer != null && !_completer!.isCompleted) {
      return _completer!.future;
    }

    final completer = Completer<AuthToken>();

    _tokenProvider.requestTokenRefresh().then(
      completer.complete,
      onError: completer.completeError,
    );

    _completer = completer;
    return completer.future;
  }

  //#endregion
}
