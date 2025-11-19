import 'package:network/network.dart';

class MockSerializer extends Serializer {
  //#region Initializers

  /// {@macro serializer}
  MockSerializer([this.error]);

  //#endregion

  final Exception? error;

  //#region Serializer

  /// Serializes the response [data] into the provided [String]
  /// otherwise it will throw an error if the request has failed.
  @override
  String serialize({
    /// The returned from the server, if any.
    required List<int>? data,

    /// The [HTTPResponse] received from the server, if any.
    required HTTPResponse? response,

    /// The Error` produced by [dio] during the request.
    required Exception? error,
  }) {
    if (this.error != null) {
      throw this.error!;
    }

    return 'data';
  }

  //#endregion
}
