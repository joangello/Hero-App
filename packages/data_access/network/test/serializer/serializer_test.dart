// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'dart:convert';
import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:network/network.dart';
import 'package:test/test.dart';

import 'serializer_test.mocks.dart';

/// {@template dummy_user}
/// This class will be used for testing purpose.
/// {@endtemplate}
class DummyUser extends Equatable {
  //#region Initializers

  /// {@macro dummy_user}
  const DummyUser({required this.id, required this.name});

  /// {@macro dummy_user}
  factory DummyUser.fromJson(Map<String, dynamic> json) {
    return DummyUser(id: json['id'] as String, name: json['name'] as String);
  }

  //#endregion

  final String id;
  final String name;

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object?> get props => [id, name];
}

@GenerateMocks([HTTPResponse])
void main() {
  group('SerializerTests', () {
    late MockHTTPResponse response;

    setUp(() {
      response = MockHTTPResponse();
    });

    group('.defaultEmptyCodes', () {
      test('Should return a defaultEmptyCodes', () {
        // Given, When, Then
        expect(Serializer.defaultEmptyCodes, equals([204, 205]));
      });
    });

    group('DataResponseSerializerTests', () {
      final serializer = DataResponseSerializer();

      test('Can be initialized', () {
        // Given, When, Then
        expect(serializer, isNotNull);
        expect(serializer, isA<DataResponseSerializer>());
      });

      group('.serialize()', () {
        test('Should throw an error if error is not null', () {
          // Given
          final data = utf8.encode('{response: status_code: 200}');

          // When, Then
          expect(
            () => serializer.serialize(
              data: data,
              response: response,
              error: const HttpException('Request failed'),
            ),
            throwsA(isA<HttpException>()),
          );
        });

        test('Should return the serialized response on valid data', () {
          // Given
          final data = utf8.encode('{"response": "test", "status": "200"}');

          // When
          final result = serializer.serialize(
            data: data,
            response: response,
            error: null,
          );

          // Then
          expect(result, isA<List<int>>());
        });

        test('Should return null on status code [204]', () {
          // Given, When
          when(response.statusCode).thenReturn(204);

          final result = serializer.serialize(
            data: null,
            response: response,
            error: null,
          );

          // Then
          expect(result, isNull);
        });

        test('Should throw a SerializationFailed on status code [500]', () {
          // Given, When
          when(response.statusCode).thenReturn(500);

          // Then
          expect(
            () => serializer.serialize(
              data: null,
              response: response,
              error: null,
            ),
            throwsA(isA<SerializationFailedException>()),
          );
        });
      });
    });

    group('JSONResponseSerializerTests', () {
      final serializer = JSONResponseSerializer();

      test('Can be initialized', () {
        // Given, When, Then
        expect(serializer, isNotNull);
        expect(serializer, isA<JSONResponseSerializer>());
      });

      group('.serialize()', () {
        test('Should throw an error if error is not null', () {
          // Given
          final data = utf8.encode('{response: test, status_code: 200}');

          // When, Then
          expect(
            () => serializer.serialize(
              data: data,
              response: response,
              error: const HttpException('Request failed'),
            ),
            throwsA(isA<HttpException>()),
          );
        });

        test('Should return the serialized response on valid data', () {
          // Given
          final data = utf8.encode('{"response": "test", "status": "200"}');
          final decodedData = utf8.decode(data);
          final expectedData = const JsonDecoder().convert(decodedData);

          // When
          final result = serializer.serialize(
            data: data,
            response: response,
            error: null,
          );

          // Then
          expect(result, isA<Map<String, dynamic>>());
          expect(result, equals(expectedData));
        });

        test('Should throw a SerializationFailed if the data decode fails', () {
          // Given, When
          const invalidData = [1, 2, 3];

          // Then
          expect(
            () => serializer.serialize(
              data: invalidData,
              response: response,
              error: null,
            ),
            throwsA(isA<SerializationFailedException>()),
          );
        });

        test('Should return null on status code [204]', () {
          // Given, When
          when(response.statusCode).thenReturn(204);

          final result = serializer.serialize(
            data: null,
            response: response,
            error: null,
          );

          // Then
          expect(result, isNull);
        });

        test('Should throw a SerializationFailed on status code [500]', () {
          // Given, When
          when(response.statusCode).thenReturn(500);

          // Then
          expect(
            () => serializer.serialize(
              data: null,
              response: response,
              error: null,
            ),
            throwsA(isA<SerializationFailedException>()),
          );
        });
      });
    });

    group('ObjectResponseSerializer', () {
      final serializer = ObjectResponseSerializer<DummyUser>(
        (json) => DummyUser.fromJson(json as Map<String, dynamic>),
      );

      test('Can be initialized', () {
        // Given, When, Then
        expect(serializer, isNotNull);
        expect(serializer, isA<ObjectResponseSerializer>());
      });

      group('.serialize()', () {
        test('Should throw an error if error is not null', () {
          // Given, When
          final data = utf8.encode('{"id": "foo", "name": "test name"}');

          // Then
          expect(
            () => serializer.serialize(
              data: data,
              response: response,
              error: const HttpException('Request failed'),
            ),
            throwsA(isA<HttpException>()),
          );
        });

        test('Should return the serialized on valid response data', () {
          // Given
          final data = utf8.encode('{"id": "foo", "name": "test name"}');
          const expectedData = DummyUser(id: 'foo', name: 'test name');

          // When
          final result = serializer.serialize(
            data: data,
            response: response,
            error: null,
          );

          // Then
          expect(result, equals(expectedData));
        });

        test('Should throw a SerializationFailed if the data decode fails', () {
          // Given, When
          const invalidData = [1, 2, 3];

          // Then
          expect(
            () => serializer.serialize(
              data: invalidData,
              response: response,
              error: null,
            ),
            throwsA(isA<SerializationFailedException>()),
          );
        });

        test('Should return null on status code [205]', () {
          // Given, When
          when(response.statusCode).thenReturn(205);

          final result = serializer.serialize(
            data: null,
            response: response,
            error: null,
          );

          // Then
          expect(result, isNull);
        });

        test('Should throw SerializationFailed on status code [400]', () {
          // Given, When
          when(response.statusCode).thenReturn(400);

          // Then
          expect(
            () => serializer.serialize(
              data: null,
              response: response,
              error: null,
            ),
            throwsA(isA<SerializationFailedException>()),
          );
        });
      });
    });

    group('StringResponseSerializerTests', () {
      final serializer = StringResponseSerializer();

      test('Can be initialized', () {
        // Given, When, Then
        expect(serializer, isNotNull);
        expect(serializer, isA<StringResponseSerializer>());
      });

      group('.serialize()', () {
        test('Should throw an error if error is not null', () {
          // Given
          final data = utf8.encode('{response: test, status_code: 200}');

          // When, Then
          expect(
            () => serializer.serialize(
              data: data,
              response: response,
              error: const HttpException('Request failed'),
            ),
            throwsA(isA<HttpException>()),
          );
        });

        test('Should return the serialized object on valid data', () {
          // Given
          const string = '{"response": "test", "status": "200"}';
          final data = utf8.encode(string);

          // When
          final result = serializer.serialize(
            data: data,
            response: response,
            error: null,
          );

          // Then
          expect(result, equals(string));
        });

        test('Should return null on [204] status code', () {
          // Given, When
          when(response.statusCode).thenReturn(204);

          final result = serializer.serialize(
            data: null,
            response: response,
            error: null,
          );

          // Then
          expect(result, isNull);
        });

        test('Should throw SerializationFailed on status code [500]', () {
          // Given, When
          when(response.statusCode).thenReturn(500);

          // Then
          expect(
            () => serializer.serialize(
              data: null,
              response: response,
              error: null,
            ),
            throwsA(isA<SerializationFailedException>()),
          );
        });
      });
    });
  });
}
