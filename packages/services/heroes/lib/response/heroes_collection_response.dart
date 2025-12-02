import 'package:equatable/equatable.dart';

/// {@template heroes_collection_response}
/// A response representing a collection of generic values.
/// {@endtemplate}
class HeroesCollectionResponse<T> extends Equatable {
  //#region Initializers

  /// {@macro collection_entry}
  const HeroesCollectionResponse({required this.data});

  /// {@macro collection_entry}
  factory HeroesCollectionResponse.fromJson(
    Map<String, dynamic> json, {
    required T Function(Map<String, dynamic>) to,
  }) => HeroesCollectionResponse(
    data: (json['results'] as List)
        .map<T>((e) => to(e as Map<String, dynamic>))
        .toList(),
  );

  /// The list of items in the collection.
  final List<T> data;

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object> get props => [data];

  //#endregion
}
