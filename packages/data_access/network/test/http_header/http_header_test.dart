// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:network/network.dart';
import 'package:test/test.dart';

void main() {
  group('HTTPHeaderTests', () {
    const sut = HTTPHeader(name: 'foo', value: 'bar');

    test('Should be initialized', () {
      // Given, When, Then
      expect(sut, isNotNull);
      expect(sut, isA<HTTPHeader>());
    });

    test('support value equality', () {
      // Given, When, Then
      expect(
        sut.props,
        equals(const HTTPHeader(name: 'foo', value: 'bar').props),
      );
      expect(
        sut.props.isNotEmpty,
        equals(const HTTPHeader(name: 'foo', value: 'bar').props.isNotEmpty),
      );
    });

    test('Should return the default Accept Language', () {
      // Given, When, Then
      expect(
        HTTPHeader.defaultAcceptLanguage().name,
        equals('Accept-Language'),
      );
      expect(HTTPHeader.defaultAcceptLanguage().value, equals('en_US;q=1'));
    });

    group('.accept()', () {
      test('Should return the accept HTTPHeader value', () {
        // Given, When, Then
        expect(HTTPHeader.accept('foo').name, equals('Accept'));
        expect(HTTPHeader.accept('foo').value, equals('foo'));
      });
    });

    group('.acceptLanguage()', () {
      test('Should return the accept language HTTPHeader value', () {
        // Given, When, Then
        expect(HTTPHeader.acceptLanguage('bar').value, equals('bar'));
        expect(
          HTTPHeader.acceptLanguage('bar').name,
          equals('Accept-Language'),
        );
      });
    });

    group('.authorization()', () {
      test('Should return the authorization HTTPHeader value', () {
        // Given, When, Then
        expect(HTTPHeader.authorization('foo-bar').value, equals('foo-bar'));
        expect(
          HTTPHeader.authorization('foo-bar').name,
          equals('Authorization'),
        );
      });
    });

    group('.bearerToken()', () {
      test('Should return the bearer token HTTPHeader value', () {
        // Given, When, Then
        expect(HTTPHeader.bearerToken('bar-foo').name, equals('Authorization'));
        expect(
          HTTPHeader.bearerToken('bar-foo').value,
          equals('Bearer bar-foo'),
        );
      });
    });

    group('.contentDisposition()', () {
      test('Should return the content disposition HTTPHeader value', () {
        // Given, When, Then
        expect(HTTPHeader.contentDisposition('foo').value, equals('foo'));
        expect(
          HTTPHeader.contentDisposition('foo').name,
          equals('Content-Disposition'),
        );
      });
    });

    group('.contentDisposition()', () {
      test('Should return the content disposition HTTPHeader value', () {
        // Given, When, Then
        expect(HTTPHeader.contentDisposition('foo').value, equals('foo'));
        expect(
          HTTPHeader.contentDisposition('foo').name,
          equals('Content-Disposition'),
        );
      });
    });

    group('.contentLength()', () {
      test('Should return the content length HTTPHeader value', () {
        // Given, When, Then
        expect(HTTPHeader.contentLength(10).name, equals('Content-Length'));
        expect(HTTPHeader.contentLength(10).value, equals('10'));
      });
    });

    group('.contentType()', () {
      test('Should return the content type HTTPHeader value', () {
        // Given, When, Then
        expect(HTTPHeader.contentType('foo').name, equals('Content-Type'));
        expect(HTTPHeader.contentType('foo').value, equals('foo'));
      });
    });
  });

  group('HTTPHeadersTests', () {
    test('HTTPHeaders can be initialized', () {
      // Given
      final sut = HTTPHeaders();

      // When, Then
      expect(sut, isNotNull);
      expect(sut, isA<HTTPHeaders>());
    });

    test('Should return the length of headers', () {
      // Given
      final sut = HTTPHeaders(
        array: [
          HTTPHeader.accept('foo'),
          HTTPHeader.acceptLanguage('bar'),
          HTTPHeader.authorization('foo-bar'),
          HTTPHeader.bearerToken('bar-foo'),
        ],
      );

      // When, Then
      expect(sut.length, equals(3));
    });

    test('Should return a dictionary representation of all headers', () {
      // Given
      final sut = HTTPHeaders(
        array: [
          HTTPHeader.accept('foo'),
          HTTPHeader.acceptLanguage('bar'),
          HTTPHeader.authorization('foo-bar'),
          HTTPHeader.bearerToken('bar-foo'),
        ],
      );

      final dictionary = {
        'Accept': 'foo',
        'Accept-Language': 'bar',
        'Authorization': 'Bearer bar-foo',
      };

      // When, Then
      expect(sut.dictionary, equals(dictionary));
    });

    test('Should return default HTTPHeaders', () {
      // Given, When, Then
      expect(HTTPHeaders.defaultHeaders().length, equals(1));
      expect(
        HTTPHeaders.defaultHeaders().headerForKey('Accept-Language'),
        isNotNull,
      );
    });

    test('Should store uniquely from dictionary', () {
      // Given, When
      final dictionary = {
        'Accept': 'foo',
        'Accept-Language': 'bar',
        'authorization': 'foo-bar',
        'Authorization': 'Bearer bar-foo',
      };

      final expectedData = {
        'Accept': 'foo',
        'Accept-Language': 'bar',
        'Authorization': 'Bearer bar-foo',
      };

      final sut = HTTPHeaders.fromDictionary(dictionary);

      // Then
      expect(sut.dictionary, equals(expectedData));
      expect(sut.length, 3);
    });

    group('.headerForKey()', () {
      test('HTTPHeaders can set and get case insentitive', () {
        // Given, When
        final sut = HTTPHeaders(
          array: [
            HTTPHeader.accept('foo'),
            HTTPHeader.acceptLanguage('bar'),
            HTTPHeader.authorization('foo-bar'),
            HTTPHeader.bearerToken('bar-foo'),
          ],
        )..append(const HTTPHeader(name: 'Accept', value: 'bar'));

        // Then
        expect(sut.headerForKey('Accept'), 'bar');
      });

      test('Should return null if the given header for key is not found', () {
        // Given, When
        final sut = HTTPHeaders(
          array: [
            HTTPHeader.accept('foo'),
            HTTPHeader.acceptLanguage('bar'),
            HTTPHeader.authorization('foo-bar'),
            HTTPHeader.bearerToken('bar-foo'),
          ],
        );

        // Then
        expect(sut.headerForKey('foo'), isNull);
      });
    });

    group('.removeHeaderForKey()', () {
      test('Should remove the value for the given header key', () {
        // Given
        var hasHeader = false;
        final sut = HTTPHeaders(
          array: [
            HTTPHeader.accept('foo'),
            HTTPHeader.acceptLanguage('bar'),
            HTTPHeader.authorization('foo-bar'),
          ],
        );

        // When
        hasHeader = sut.headerForKey('Accept-Language') != null;
        sut.removeHeaderForKey('Accept-Language');

        // Then
        expect(hasHeader, equals(true));
        expect(sut.headerForKey('Accept-Language'), isNull);
      });

      test('Should not remove any header when not present', () {
        // Given, When
        final sut = HTTPHeaders(array: [HTTPHeader.accept('foo')])
          ..removeHeaderForKey('Accept-Language-X');

        // When, Then
        expect(sut.headerForKey('Accept'), isNotNull);
      });
    });

    group('.setHeader', () {
      test('Should update the header value', () {
        // Given, When
        final sut = HTTPHeaders(
          array: [
            HTTPHeader.accept('foo'),
            HTTPHeader.acceptLanguage('bar'),
            HTTPHeader.authorization('foo-bar'),
            HTTPHeader.bearerToken('bar-foo'),
          ],
        )..setHeader(name: 'Accept-Language', header: 'baz');

        // Then
        expect(sut.dictionary.containsKey('Accept-Language'), isTrue);
        expect(sut.dictionary['Accept-Language'], equals('baz'));
      });
    });

    test('HTTPHeaders addition operator', () {
      // Given
      var sut = HTTPHeaders(
        array: [
          HTTPHeader.accept('foo'),
          HTTPHeader.acceptLanguage('bar'),
          HTTPHeader.authorization('foo-bar'),
          HTTPHeader.bearerToken('bar-foo'),
        ],
      );

      final rhs = HTTPHeaders(
        array: const [
          HTTPHeader(name: 'foo', value: 'bar'),
          HTTPHeader(name: 'xyz', value: 'baz'),
        ],
      );

      final headers = {
        'Accept': 'foo',
        'Accept-Language': 'bar',
        'Authorization': 'Bearer bar-foo',
        'foo': 'bar',
        'xyz': 'baz',
      };

      // When
      sut = sut + rhs;

      // Then
      expect(sut.length, equals(5));
      expect(sut.dictionary, equals(headers));
    });
  });
}
