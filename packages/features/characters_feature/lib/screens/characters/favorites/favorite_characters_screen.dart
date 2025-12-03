import 'package:character_api/repository/character/models/character/character.dart';
import 'package:design_system/components/card/ds_card.dart';
import 'package:design_system/extensions/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../routes/routes.dart';
import 'bloc/favorite_characters_bloc.dart';

/// {@template favorite_characters_screen}
/// Renders the list of favorite characters using a card.
/// {@endtemplate}
class FavoriteCharactersScreen extends StatelessWidget {
  //#region Initializer

  /// {@macro favorite_characters_screen}
  const FavoriteCharactersScreen({super.key});

  //#endregion

  //#region Overridden methods

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Favorites',
          style: context.theme.textTheme.headlineMedium,
        ),
      ),
      body: BlocProvider(
        create: (context) => FavoriteCharactersBloc(
          characterRepository: context.read(),
          favoritesRepository: context.read(),
        )..add(const FavoriteSubscribeToFavoriteCharactersUpdatedsEvent()),
        child: BlocBuilder<FavoriteCharactersBloc, FavoriteCharactersState>(
          builder: (context, state) {
            return LayoutBuilder(
              builder: (context, constraints) {
                return ListView.separated(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.theme.spacingTheme.lg,
                  ).copyWith(top: context.theme.spacingTheme.xlg),
                  itemCount: state.characters.length,
                  itemBuilder: (context, index) {
                    final character = state.characters.reversed.toList()[index];

                    return _CharacterCard(
                      character: character,
                      onFavoriteToggle: (id) {
                        context.read<FavoriteCharactersBloc>().add(
                          FavoriteToggledEvent(id),
                        );
                      },
                    );
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(height: context.theme.spacingTheme.md);
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }

  //#endregion
}

class _CharacterCard extends StatelessWidget {
  //#region Initializer

  const _CharacterCard({
    required this.character,
    required this.onFavoriteToggle,
  });

  //#endregion

  //#region Properties

  /// Represents a superhero or villain with core attributes and nested details.
  final Character character;

  /// Callback invoked when the user toggles the favorite state
  /// of a character.
  final void Function(String characterId) onFavoriteToggle;

  //#endregion

  //#region Overridden methods

  @override
  Widget build(BuildContext context) {
    final imageAsset =
        'assets/images/${character.id}-${character.characterName}.jpg';

    return InkWell(
      onTap: () {
        context.pushNamed(
          characterDetailScreen,
          pathParameters: {
            'id': character.id,
            'name': character.characterName,
          },
        );
      },
      child: DSCard(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          spacing: context.theme.spacingTheme.md,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(
                context.theme.spacingTheme.md,
              ),
              child: Image.asset(
                imageAsset,
                errorBuilder: (context, error, stackTrace) {
                  return Image.asset(
                    'assets/images/no-portrait.jpg',
                    key: UniqueKey(),
                    package: 'characters_feature',
                    height: 180,
                    width: 140,
                    fit: BoxFit.cover,
                  );
                },
                key: UniqueKey(),
                package: 'characters_feature',
                height: 180,
                width: 140,
                fit: BoxFit.cover,
              ),
            ),
            Expanded(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: FractionallySizedBox(
                          widthFactor: 0.9,
                          child: Text(
                            '${character.id}. ${character.name}',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      GestureDetector(
                        child: Icon(
                          character.isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: context.theme.dsColorScheme.error,
                          size: 40,
                        ),
                        onTap: () => onFavoriteToggle.call(character.id),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  //#endregion
}
