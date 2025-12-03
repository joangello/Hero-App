import 'package:heroes/heroes_client.dart';
import 'package:token_provider/token_provider.dart';

import 'bootstrap.dart';
import 'main_common.dart';

/// nodoc
class DummyTokenProvider extends TokenProvider {
  /// nodoc
  DummyTokenProvider({this.tokenRefreshError});

  /// An error to thrown.
  final Exception? tokenRefreshError;

  /// Send a request to the provider to refresh the token.
  @override
  Future<AuthToken> requestTokenRefresh() async {
    if (tokenRefreshError != null) throw tokenRefreshError!;

    return const AuthToken(
      idToken: '',
      accessToken: '',
    );
  }

  /// Fetches the current access token available in the session
  /// returns null when no session is active at the moment.
  @override
  Future<AuthToken?> retrieveToken() async {
    return const AuthToken(
      idToken: '',
      accessToken: '',
    );
  }
}

void main() {
  bootstrap((binding) async {
    const url = 'https://superheroapi.com/api/67ddbef7fa71192941d9007e2fe5fcf8';

    final heroesClient = HeroesClient(
      url: url,
      tokenProvider: DummyTokenProvider(),
    );

    return mainCommon(binding: binding, heroesClient: heroesClient);
  });
}
