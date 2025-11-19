// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'dart:typed_data';
import 'package:network/network.dart';
import 'package:test/test.dart';

void main() {
  group('MultiPartFormFileTests', () {
    test('Should be initialized', () {
      // Given
      final fileData = Uint8List.fromList([1, 2, 3, 4]);

      final sut = MultiPartFormFile(
        mimeType: MultiPartFormMimeType.csv(),
        data: fileData,
        name: 'test_file.csv',
      );

      // When, Then
      expect(sut, isA<MultiPartFormFile>());
      expect(sut.data, equals(fileData));
      expect(sut.name, equals('test_file.csv'));
      expect(sut.mimeType, equals(MultiPartFormMimeType.csv()));
    });

    group('props', () {
      test('Support value equality', () {
        // Given
        final fileData = Uint8List.fromList([1, 2, 3, 4]);
        final differentData = Uint8List.fromList([5, 6, 7, 8]);

        // When
        final sut = MultiPartFormFile(
          mimeType: MultiPartFormMimeType.csv(),
          data: fileData,
          name: 'test_file.csv',
        );

        // Then
        expect(
          sut.props,
          equals(
            MultiPartFormFile(
              mimeType: MultiPartFormMimeType.csv(),
              data: fileData,
              name: 'test_file.csv',
            ).props,
          ),
          reason: 'Same properties should be equal',
        );

        expect(
          sut.props,
          isNot(
            equals(
              MultiPartFormFile(
                mimeType: MultiPartFormMimeType.jpeg(),
                data: fileData,
                name: 'test_file.csv',
              ).props,
            ),
          ),
          reason: 'Different mime types should not be equal',
        );

        expect(
          sut.props,
          isNot(
            equals(
              MultiPartFormFile(
                mimeType: MultiPartFormMimeType.csv(),
                data: differentData,
                name: 'test_file.csv',
              ).props,
            ),
          ),
          reason: 'Different data should not be equal',
        );

        expect(
          sut.props,
          isNot(
            equals(
              MultiPartFormFile(
                mimeType: MultiPartFormMimeType.csv(),
                data: fileData,
                name: 'different_file.csv',
              ).props,
            ),
          ),
          reason: 'Different names should not be equal',
        );
      });
    });
  });

  group('MultiPartFormMimeTypeTests', () {
    test('Should be initialized with correct types', () {
      // Given
      final csv = MultiPartFormMimeType.csv();
      final jpeg = MultiPartFormMimeType.jpeg();
      final pdf = MultiPartFormMimeType.pdf();
      final png = MultiPartFormMimeType.png();

      // When, Then
      expect(csv.subType, equals('csv'));
      expect(csv.type, equals('text'));
      expect(jpeg.subType, equals('jpeg'));
      expect(jpeg.type, equals('image'));
      expect(pdf.subType, equals('pdf'));
      expect(pdf.type, equals('application'));
      expect(png.subType, equals('png'));
      expect(png.type, equals('image'));
    });

    test('Should format mime type string correctly', () {
      // Given
      final csv = MultiPartFormMimeType.csv();
      final jpeg = MultiPartFormMimeType.jpeg();
      final pdf = MultiPartFormMimeType.pdf();
      final png = MultiPartFormMimeType.png();

      // When, Then
      expect(csv.toString(), equals('text/csv'));
      expect(jpeg.toString(), equals('image/jpeg'));
      expect(pdf.toString(), equals('application/pdf'));
      expect(png.toString(), equals('image/png'));
    });
  });
}
