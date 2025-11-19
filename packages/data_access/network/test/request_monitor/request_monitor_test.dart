// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

// ignore_for_file: void_checks

import 'dart:convert';

import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:network/network.dart';
import 'package:test/test.dart';

import 'request_monitor_test.mocks.dart';

@GenerateMocks([RequestMonitor, HTTPResponse])
void main() {
  group('RequestMonitorTests', () {
    late MockRequestMonitor monitor;
    late MockHTTPResponse response;
    late CompositeRequestMonitor sut;

    const data = '{"foo": "bar"}';
    final encode = utf8.encode(data);

    setUp(() {
      monitor = MockRequestMonitor();
      response = MockHTTPResponse();
      sut = CompositeRequestMonitor([monitor]);
    });

    group('CompositeRequestMonitor', () {
      test('Can be initialized', () {
        // Given, When, Then
        expect(sut, isNotNull);
        expect(sut, isA<CompositeRequestMonitor>());
      });
    });

    group('.dataRequestDidValidate()', () {
      test('Should call dataRequestDidValidate', () {
        // Given, When
        when(
          monitor.requestDidValidate(
            any,
            data: anyNamed('data'),
            response: anyNamed('response'),
            result: anyNamed('result'),
          ),
        ).thenReturn(<String, dynamic>{});

        sut.requestDidValidate(
          DataRequest(
            method: HTTPMethod.get,
            url: Uri.parse('https://httpbin.org'),
          ),
          data: encode,
          response: response,
          result: Result.failure(Exception()),
        );

        // Then
        verify(
          monitor.requestDidValidate(
            any,
            data: anyNamed('data'),
            response: anyNamed('response'),
            result: anyNamed('result'),
          ),
        ).called(1);
      });
    });

    group('.requestDidFailToInitialize()', () {
      test('Check that requestDidFailToInitialize parameters '
          'are correct', () {
        // Given, When
        when(
          monitor.requestDidFailToInitialize(any, error: anyNamed('error')),
        ).thenReturn(<String, dynamic>{});

        sut.requestDidFailToInitialize(
          DataRequest(
            method: HTTPMethod.get,
            url: Uri.parse('https://httpbin.org'),
          ),
          error: const ConnectionException(),
        );

        final captured = verify(
          monitor.requestDidFailToInitialize(
            captureAny,
            error: captureAnyNamed('error'),
          ),
        ).captured;

        // Then
        expect(captured[0], isA<DataRequest>());
        expect(captured[1], isA<ConnectionException>());
      });
    });
  });
}
