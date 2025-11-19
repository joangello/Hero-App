// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:network/network.dart';
import 'package:test/test.dart';

void main() {
  group('HTTPResponseTests', () {
    test('Should be initialized', () {
      // Given, When
      final sut = HTTPResponse(
        contentLength: 10,
        headers: HTTPHeaders(array: [HTTPHeader.accept('foo')]),
        reasonPhrase: 'OK',
        statusCode: 200,
        url: Uri.parse('https://httpbin.org'),
      );

      // Then
      expect(sut, isNotNull);
      expect(sut, isA<HTTPResponse>());
      expect(sut.contentLength, equals(10));
      expect(sut.reasonPhrase, equals('OK'));
      expect(sut.statusCode, equals(200));
      expect(sut.url.toString(), equals('https://httpbin.org'));
      expect(
        sut.headers,
        equals(HTTPHeaders(array: [HTTPHeader.accept('foo')])),
      );
    });
  });
}
