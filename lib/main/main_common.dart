import 'package:character_api/repository/character/repository/character_repository.dart';
import 'package:character_api/resource/character/resource/character_resource.dart';
import 'package:flutter/material.dart';
import 'package:heroes/heroes_client.dart';

import '../app/app.dart';

/// Initializes core services and returns the root [Widget] of the app.
///
/// This method is intended to be shared across different environments
/// (e.g., dev, stg, prod) to avoid code duplication when setting up the
/// application.
Future<Widget> mainCommon({
  required WidgetsBinding binding,
  required HeroesClient heroesClient,
}) async {
  final characterResource = CharacterResource(heroesClient);
  final characterRepository = CharacterRepository(
    characterResource: characterResource,
  );

  return App(
    characterRepository: characterRepository,
  );
}
