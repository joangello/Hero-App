// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

/// {@template auth_tokens}
/// A model representing the authentication tokens associated with a
/// user session.
///
/// These tokens are usually returned after a successful
/// sign-in or refresh operation
/// and are required for managing authenticated sessions securely.
/// {@endtemplate}
class AuthToken {
  /// {@macro auth_tokens}
  const AuthToken({required this.idToken, required this.accessToken});

  /// The identity token containing user identity claims.
  final String idToken;

  /// The access token used for authorization.
  final String accessToken;
}

/// {@template token_provider}
/// The Token Provider Class is responsible for managing authentication
/// tokens for users. It typically handles tasks such as obtaining initial
/// tokens upon user authentication, refreshing tokens when they expire, and
/// providing the necessary tokens to authenticate API requests to the backend.
/// {@endtemplate}
abstract class TokenProvider {
  /// Fetches the current access token available in the session
  /// returns null when no session is active at the moment.
  Future<AuthToken> requestTokenRefresh();

  /// Send a request to the provider to refresh the token.
  Future<AuthToken?> retrieveToken();
}
