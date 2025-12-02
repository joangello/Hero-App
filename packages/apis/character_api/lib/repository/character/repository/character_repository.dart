import 'package:equatable/equatable.dart';

import '../../../../resource/resource.dart';
import '../../../exception/hero_api_exception.dart';
import '../models/models.dart';

/// {@template collection}
/// Model representing a collection of generic values.
/// {@endtemplate}
class Collection<T> extends Equatable {
  //#region Initializers

  /// {@macro collection}
  const Collection({required this.content, required this.metadata});

  /// The list of items in the collection.
  final List<T> content;

  /// The metadata information.
  final Metadata metadata;

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object> get props => [
    content,
    metadata,
  ];

  //#endregion
}

/// {@template metadata}
/// Model representing the metadata inside the collection entry.
/// {@endtemplate}
class Metadata extends Equatable {
  //#region Initializers

  /// {@macro metadata}
  const Metadata({
    required this.currentPage,
    required this.itemsPerPage,
    required this.totalItems,
    required this.totalPages,
  });

  /// Creates an instance of the [Metadata] from
  /// the given entry.
  factory Metadata.fromEntry(MetadataEntry entry) {
    return Metadata(
      currentPage: entry.currentPage,
      itemsPerPage: entry.itemsPerPage,
      totalItems: entry.totalItems,
      totalPages: entry.totalPages,
    );
  }

  //#endregion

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

/// {@template character_repository}
/// A repository responsible for handling character-related data operations.
///
/// The [CharacterRepository] acts as an abstraction over one or more data
/// sources (e.g. remote APIs, local cache, databases), and provides a
/// high-level interface to interact with character information.
///
/// Typical responsibilities include:
/// - Retrieving lists of characters.
/// - Searching characters by name or other criteria.
/// - Fetching detailed information for a single character.
///
/// Consumers of this repository should not need to know where the data
/// comes from, only how to request it.
/// {@endtemplate}
class CharacterRepository {
  //#region Initializer

  /// {@macro character_repository}
  CharacterRepository({required this.characterResource});

  //#endregion

  //#region Properties

  /// The resource responsible for making API calls for pet-related data.
  final CharacterResource characterResource;

  //#endregion

  //#region Instance methods

  /// Retrieves a list of characters from the heroes API.
  ///
  /// Returns a list of [CharacterEntry] instances representing each character.
  ///
  /// Throws a [RetrieveCharactersException] if the request fails or the
  /// response cannot be parsed correctly.
  Future<Collection<Character>> retrieve({
    required int page,
    required int pageSize,
  }) async {
    try {
      final response = await characterResource.retrieve(
        page: page,
        pageSize: pageSize,
      );
      return Collection(
        content: response.content.map(Character.fromEntry).toList(),
        metadata: Metadata.fromEntry(response.metadata),
      );
    } on RetrieveCharactersException catch (_) {
      rethrow;
    } catch (error) {
      throw RetrieveCharactersException(error, StackTrace.current);
    }
  }

  /// Searches characters whose name matches the given [name] query.
  ///
  /// The underlying endpoint is expected to return a collection of characters
  /// that match or partially match the provided [name].
  ///
  /// Throws a [SearchCharacterException] if the request fails or if the
  /// response cannot be parsed correctly.
  Future<List<Character>> search(String name) async {
    try {
      final entries = await characterResource.search(name);
      return entries.map(Character.fromEntry).toList();
    } catch (exception, statckTrace) {
      throw SearchCharacterException(exception, statckTrace);
    }
  }

  /// Retrieves the full details of a specific character by its unique [id].
  ///
  /// Throws a [ShowCharacterException] if the request fails or if the
  /// character data cannot be parsed properly.
  Future<Character> show(String id) async {
    try {
      final character = await characterResource.show(id);
      return Character.fromEntry(character);
    } on ShowCharacterException catch (_) {
      rethrow;
    } catch (error) {
      throw ShowCharacterException(error, StackTrace.current);
    }
  }

  //#endregion
}
