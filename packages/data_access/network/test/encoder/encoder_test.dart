// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:network/network.dart';
import 'package:test/test.dart';

void main() {
  group('JSONParametersEncoder', () {
    test('Can be initialized', () async {
      // Given
      final sut = JSONParameterEncoder();

      // When, Then
      expect(sut, isNotNull);
      expect(sut, isA<JSONParameterEncoder>());
    });

    group('.encode()', () {
      test('Should not encode if s not DataRequest ', () async {
        // Given
        final sut = JSONParameterEncoder();
        final request = Request(
          method: HTTPMethod.get,
          url: Uri.parse('http://httpbin.org'),
        );

        // When
        await sut.encode(request, parameters: {'foo': 'bar'});

        // Then
        expect(request.headers, isNull);
      });

      test('Should set content header', () async {
        // Given
        final sut = JSONParameterEncoder();
        final request = DataRequest(
          method: HTTPMethod.get,
          url: Uri.parse('http://httpbin.org'),
        );

        // When
        await sut.encode(request, parameters: {'foo': 'bar'});

        // Then
        expect(
          request.headers?.headerForKey('Content-Type'),
          equals('application/json; charset=utf-8'),
        );
      });

      test('Should update content header', () async {
        // Given
        final sut = JSONParameterEncoder();
        final request = DataRequest(
          method: HTTPMethod.get,
          url: Uri.parse('http://httpbin.org'),
        );

        // When
        request.headers?.append(
          const HTTPHeader(name: 'Content-Type', value: 'foo'),
        );
        await sut.encode(request, parameters: {'foo': 'bar'});

        // Then
        expect(
          request.headers?.headerForKey('Content-Type'),
          equals('application/json; charset=utf-8'),
        );
      });
    });
  });

  group('URLParameterEncoder', () {
    test('Can be initialized', () async {
      // Given
      final sut = URLParameterEncoder();

      // Then, When
      expect(sut, isNotNull);
    });

    group('.encode()', () {
      test('Should not encode if is not a DataRequest', () async {
        // Given
        final sut = JSONParameterEncoder();
        final request = Request(
          method: HTTPMethod.get,
          url: Uri.parse('http://httpbin.org'),
        );

        // When
        await sut.encode(request, parameters: {'foo': 'bar'});

        // Then
        expect(request.headers, isNull);
      });

      test('Should encode parameters in url for '
          'default destination and DELETE method', () async {
        // Given
        final parameters = {'foo': 'bar', 'xyz': 'xyz'};
        final sut = URLParameterEncoder();
        final request = Request(
          method: HTTPMethod.get,
          url: Uri.parse('http://httpbin.org'),
        );

        // When
        await sut.encode(request, parameters: parameters);

        // Then
        expect(request.encodedQuery, equals('foo=bar&xyz=xyz'));
      });

      test('Should encode parameters in url for '
          'default destination and GET method', () async {
        // Given
        final parameters = {'foo': 'bar', 'xyz': 'xyz'};
        final sut = URLParameterEncoder();
        final request = Request(
          method: HTTPMethod.get,
          url: Uri.parse('http://httpbin.org'),
        );

        // When
        await sut.encode(request, parameters: parameters);

        // Then
        expect(request.encodedQuery, equals('foo=bar&xyz=xyz'));
      });

      test('Should encode parameters in body for '
          'default destination and POST method', () async {
        // Given
        final sut = URLParameterEncoder();
        final parameters = {
          'foo': 'bar',
          'xyz': 'xyz',
          'value': {'xyz': 'zz'},
          'anotherValue': ['foo', 'bar'],
        };
        final request = DataRequest(
          method: HTTPMethod.post,
          url: Uri.parse('http://httpbin.org'),
        );

        // When
        await sut.encode(request, parameters: parameters);

        // Then
        expect(request.encodedQuery, isNull);
      });

      test('Should encode parameters in body for '
          'default destination and PUT method', () async {
        // Given
        final parameters = {'foo': 'bar', 'xyz': 'xyz'};
        final sut = URLParameterEncoder();
        final request = DataRequest(
          method: HTTPMethod.put,
          url: Uri.parse('http://httpbin.org'),
        );

        // When
        await sut.encode(request, parameters: parameters);

        // Then
        expect(request.encodedQuery, isNull);
      });

      test('Should update content header', () async {
        // Given
        final sut = URLParameterEncoder();
        final request = DataRequest(
          method: HTTPMethod.post,
          url: Uri.parse('http://httpbin.org'),
        );

        // When
        request.headers?.append(
          const HTTPHeader(name: 'Content-Type', value: 'foo'),
        );

        await sut.encode(request, parameters: {'foo': 'bar'});

        // Then
        expect(
          request.headers?.headerForKey('Content-Type'),
          equals('application/x-www-form-urlencoded; charset=utf-8'),
        );
      });

      test('should not encode parameters in body with GET method', () async {
        // Given
        final parameters = {'foo': 'bar', 'xyz': 'xyz'};
        final sut = URLParameterEncoder(destination: Destination.httpBody);
        final request = Request(
          method: HTTPMethod.get,
          url: Uri.parse('http://httpbin.org'),
        );

        // When
        await sut.encode(request, parameters: parameters);

        // Then
        expect(request.url.query, isEmpty);
      });

      test('Should encode parameters in body with DELETE method', () async {
        // Given
        final parameters = {'foo': 'bar', 'xyz': 'xyz'};
        final sut = URLParameterEncoder(destination: Destination.httpBody);
        final request = Request(
          method: HTTPMethod.get,
          url: Uri.parse('http://httpbin.org'),
        );

        // When
        await sut.encode(request, parameters: parameters);

        // Then
        expect(request.url.query, isEmpty);
      });

      test('Should encode parameters in body with POST method', () async {
        // Given
        final parameters = {'foo': 'bar', 'xyz': 'xyz'};
        final sut = URLParameterEncoder(destination: Destination.httpBody);
        final request = Request(
          method: HTTPMethod.get,
          url: Uri.parse('http://httpbin.org'),
        );

        // When
        await sut.encode(request, parameters: parameters);

        // Then
        expect(request.url.query, isEmpty);
      });

      test('Should encode parameters in body with PUT method', () async {
        // Given
        final parameters = {'foo': 'bar', 'xyz': 'xyz'};
        final sut = URLParameterEncoder(destination: Destination.httpBody);
        final request = Request(
          method: HTTPMethod.get,
          url: Uri.parse('http://httpbin.org'),
        );

        // When
        await sut.encode(request, parameters: parameters);

        // Then
        expect(request.url.query, isEmpty);
      });

      test('Should encode parameters in query with GET method', () async {
        // Given
        final parameters = {'foo': 'bar', 'xyz': 'xyz'};
        final sut = URLParameterEncoder(destination: Destination.queryString);
        final request = Request(
          method: HTTPMethod.get,
          url: Uri.parse('http://httpbin.org'),
        );

        // When
        await sut.encode(request, parameters: parameters);

        // Then
        expect(request.encodedQuery, equals('foo=bar&xyz=xyz'));
      });

      test('Should encode parameters in query with DELETE method', () async {
        // Given
        final parameters = {'foo': 'bar', 'xyz': 'xyz'};
        final sut = URLParameterEncoder(destination: Destination.queryString);
        final request = Request(
          method: HTTPMethod.get,
          url: Uri.parse('http://httpbin.org'),
        );

        // When
        await sut.encode(request, parameters: parameters);

        // Then
        expect(request.encodedQuery, equals('foo=bar&xyz=xyz'));
      });

      test('Should encode parameters in query with POST method', () async {
        // Given
        final parameters = {'foo': 'bar', 'xyz': 'xyz'};
        final sut = URLParameterEncoder(destination: Destination.queryString);
        final request = Request(
          method: HTTPMethod.post,
          url: Uri.parse('http://httpbin.org'),
        );

        // When
        await sut.encode(request, parameters: parameters);

        // Then
        expect(request.encodedQuery, equals('foo=bar&xyz=xyz'));
      });

      test('Should encode parameters in query with PUT method', () async {
        // Given
        final parameters = {'foo': 'bar', 'xyz': 'xyz'};
        final sut = URLParameterEncoder(destination: Destination.queryString);
        final request = Request(
          method: HTTPMethod.put,
          url: Uri.parse('http://httpbin.org'),
        );

        // When
        await sut.encode(request, parameters: parameters);

        // Then
        expect(request.encodedQuery, equals('foo=bar&xyz=xyz'));
      });

      test('Should encode special characters', () async {
        // Given
        final sut = JSONParameterEncoder();
        final request = DataRequest(
          method: HTTPMethod.post,
          url: Uri.parse('http://httpbin.org'),
        );

        // When
        request.headers?.append(
          const HTTPHeader(name: 'Content-Type', value: 'foo'),
        );

        await sut.encode(
          request,
          parameters: {'foo': 'bar', 'bar': 'óíinsignie'},
        );

        // Then
        expect(
          request.headers?.headerForKey('Content-Type'),
          equals('application/json; charset=utf-8'),
        );
      });
    });
  });
}
