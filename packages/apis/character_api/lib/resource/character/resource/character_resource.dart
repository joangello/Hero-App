import 'dart:math';

// Copyright (c) 2023, Flexio
// https://www.goflexio.com/

import 'package:equatable/equatable.dart';
import 'package:heroes/heroes.dart';

import '../../../exception/hero_api_exception.dart';
import '../../resource.dart';

/// {@template collection_entry}
/// Model representing a collection of generic values.
/// {@endtemplate}
class CollectionEntry<T> extends Equatable {
  //#region Initializers

  /// {@macro collection_entry}
  const CollectionEntry({required this.content, required this.metadata});

  /// The list of items in the collection.
  final List<T> content;

  /// The metadata information.
  final MetadataEntry metadata;

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object> get props => [
    content,
    metadata,
  ];

  //#endregion
}

/// {@template metadata_entry}
/// Model representing the metadata inside the collection entry.
/// {@endtemplate}
class MetadataEntry extends Equatable {
  //#region Initializers

  /// {@macro metadata_entry}
  const MetadataEntry({
    required this.currentPage,
    required this.itemsPerPage,
    required this.totalItems,
    required this.totalPages,
  });

  /// {@macro metadata_entry}
  factory MetadataEntry.fromJson(Map<String, dynamic> json) => MetadataEntry(
    currentPage: json['currentPage'] as int,
    itemsPerPage: json['itemsPerPage'] as int,
    totalItems: json['totalItems'] as int,
    totalPages: json['totalPages'] as int,
  );

  /// The current page.
  final int currentPage;

  /// The number of items per page.
  final int itemsPerPage;

  /// The number of total items.
  final int totalItems;

  /// The number of total pages.
  final int totalPages;

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object> get props => [
    currentPage,
    itemsPerPage,
    totalItems,
    totalPages,
  ];

  //#endregion
}

/// {@template character_resource}
/// A class responsible for managing character-related operations via the
/// Heroes API.
///
/// The [CharacterResource] provides methods for retrieving, searching and
/// showing detailed information about characters. It uses an authenticated
/// [HeroesClient] to interact with the backend API endpoints.
///
/// Typical usage:
///
/// ```dart
/// final resource = CharacterResource(heroesClient);
/// final characters = await resource.retrieve();
/// ```
/// {@endtemplate}
class CharacterResource {
  //#region Initializer

  /// {@macro character_resource}
  CharacterResource(this.heroesClient);

  //#endregion

  /// The client that is responsible for handling communications
  /// with the Heroes API.
  final HeroesClient heroesClient;

  //#region private Static properties

  static const int _kFirstId = 1;

  static const int _kLastId = 731;

  static const int _kPageSize = 20;

  //#endregion

  //#region Instance methods

  /// Retrieves a list of characters from the heroes API.
  ///
  /// Returns a list of [CharacterEntry] instances representing each character.
  ///
  /// Throws a [RetrieveCharactersException] if the request fails or the
  /// response cannot be parsed correctly.
  Future<CollectionEntry<CharacterEntry>> retrieve({
    int page = 1,
    int pageSize = 20,
  }) async {
    try {
      return _retrieve(page: page, pageSize: pageSize);
    } catch (exception, statckTrace) {
      throw RetrieveCharactersException(exception, statckTrace);
    }
  }

  /// Searches characters whose name matches the given [name] query.
  ///
  /// This method sends a GET request to the search endpoint using
  /// [heroesClient] and parses the response into a
  /// [HeroesCollectionResponse] of [CharacterEntry] objects.
  ///
  /// The underlying endpoint is expected to return a collection of characters
  /// that match or partially match the provided [name].
  ///
  /// Returns a list of [CharacterEntry] with the characters that satisfy the
  /// search criteria.
  ///
  /// Throws a [SearchCharacterException] if the request fails or if the
  /// response cannot be parsed correctly.
  Future<List<CharacterEntry>> search(String name) async {
    try {
      final request = await heroesClient.get('/search/$name');

      return request.responseOf((json) {
        return HeroesCollectionResponse.fromJson(
          json as Map<String, dynamic>,
          to: CharacterEntry.fromJson,
        ).data;
      });
    } catch (exception, statckTrace) {
      throw SearchCharacterException(exception, statckTrace);
    }
  }

  /// Retrieves the full details of a specific character by its unique [id].
  ///
  /// This method sends a GET request to the `/{id}` endpoint using an
  /// authenticated [heroesClient]. If the request is successful, it returns
  /// a fully populated [CharacterEntry] object with all available data
  /// about the character.
  ///
  /// Throws a [ShowCharacterException] if the request fails or if the
  /// character data cannot be parsed properly.
  Future<CharacterEntry> show(int id) async {
    try {
      final request = await heroesClient.get('$id');

      return request.responseOf((json) {
        return CharacterEntry.fromJson(json as Map<String, dynamic>);
      });
    } catch (exception, statckTrace) {
      throw ShowCharacterException(exception, statckTrace);
    }
  }

  //#endregion

  //#region Private methods

  Future<CollectionEntry<CharacterEntry>> _retrieve({
    int page = 1,
    int pageSize = 10,
  }) async {
    final size = min(pageSize, _kPageSize);

    if (page < 1) {
      throw ArgumentError.value(page, 'page', 'must be >= 1');
    }

    const totalItems = (_kLastId - _kFirstId) + 1;
    print('totalItems: $totalItems');
    final totalPages = (totalItems / size).ceil();

    if (page > totalPages) {
      return CollectionEntry(
        content: const [],
        metadata: MetadataEntry(
          currentPage: page,
          itemsPerPage: pageSize,
          totalItems: totalItems,
          totalPages: totalPages,
        ),
      );
    }

    final startIndex = _kFirstId + (page - 1) * size;
    final endIndex = startIndex + size - 1;

    final characters = <CharacterEntry>[];

    for (var id = startIndex; id <= endIndex; id++) {
      final request = await heroesClient.get('$id');
      final entry = await request.responseOf((json) {
        return CharacterEntry.fromJson(json as Map<String, dynamic>);
      });

      characters.add(entry);
    }

    return CollectionEntry(
      content: characters,
      metadata: MetadataEntry(
        currentPage: page,
        itemsPerPage: pageSize,
        totalItems: totalItems,
        totalPages: totalPages,
      ),
    );
  }

  //#endregion
}
