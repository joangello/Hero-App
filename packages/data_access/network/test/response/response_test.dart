// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'dart:io';

import 'package:network/network.dart';
import 'package:test/test.dart';

void main() {
  group('ResponseTests', () {
    final url = Uri.parse('https://httpbin.org/get');
    final data = [400, 402];
    final headers = HTTPHeaders(
      array: const [HTTPHeader(name: 'foo', value: 'bar')],
    );

    test('Can be initialized', () {
      // Given, When
      final response = Response(
        result: Result(
          failure: const HttpException('Request failed'),
          success: 'success',
        ),
        data: data,
        response: HTTPResponse(
          contentLength: 5,
          headers: headers,
          reasonPhrase: 'failed to parse data',
          statusCode: 500,
          url: url,
        ),
      );

      // Then
      expect(response, isNotNull);
      expect(response, isA<Response>());
      expect(response.error, isA<HttpException>());
      expect(response.value, isA<String>());
    });

    group('.mapError()', () {
      test('Should convert error to new object error', () {
        // Given
        final response = Response(
          result: Result<Void, Exception>.failure(
            const HttpException('Request failed'),
          ),
          data: data,
          response: HTTPResponse(
            contentLength: 5,
            headers: headers,
            reasonPhrase: 'failed to parse data',
            statusCode: 500,
            url: url,
          ),
        );

        // When
        final result = response.mapError(
          (error) => CreateURLRequestException(error: error),
        );

        // Then
        expect(result.data, equals(data));
        expect(result.response?.contentLength, equals(5));
        expect(result.response?.reasonPhrase, equals('failed to parse data'));
        expect(result.response?.statusCode, equals(500));
        expect(result.result.failure, isA<CreateURLRequestException>());
      });

      test('Should return result of type success if failure is null ', () {
        // Given
        final response = Response(
          result: Result.success('success'),
          data: data,
          response: HTTPResponse(
            contentLength: 5,
            headers: headers,
            reasonPhrase: 'failed to parse data',
            statusCode: 500,
            url: url,
          ),
        );

        // When
        final result = response.mapError(
          (error) => CreateURLRequestException(error: error),
        );

        // Then
        expect(result.result.failure, isNull);
        expect(result.result.success, equals('success'));
      });
    });

    group('.mapSuccess()', () {
      test('Should convert success to new object succes', () {
        // Given
        final response = Response(
          result: Result.success('success'),
          data: data,
          response: HTTPResponse(
            contentLength: 5,
            headers: headers,
            reasonPhrase: 'failed to parse data',
            statusCode: 500,
            url: url,
          ),
        );

        // When
        final result = response.mapSuccess((success) => '');

        // Then
        expect(result.data, equals(data));
        expect(result.response?.contentLength, equals(5));
        expect(result.response?.reasonPhrase, equals('failed to parse data'));
        expect(result.response?.statusCode, equals(500));
        expect(result.result.success, equals(''));
      });

      test('Should return result of type failure if success is null', () {
        // Given
        final response = Response(
          result: Result<Void, HttpException>.failure(
            const HttpException('Request failed'),
          ),
          data: data,
          response: HTTPResponse(
            contentLength: 5,
            headers: headers,
            reasonPhrase: 'failed to parse data',
            statusCode: 500,
            url: url,
          ),
        );

        // When
        final result = response.mapSuccess((success) => '');

        // Then
        expect(result.result.success, isNull);
        expect(result.result.failure, isA<HttpException>());
      });
    });
  });
}
