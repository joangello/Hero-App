import 'package:character_api/repository/character/models/character/character.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../routes/routes.dart';
import 'bloc/search_characters_bloc.dart';

/// {@template search_characters_screen}
///
/// Represents the view for the search movie.
///
/// {@endtemplate}
class SearchCharactersScreen extends StatelessWidget {
  //#region Initializers

  /// {@macro search_characters_screen}
  const SearchCharactersScreen({super.key});

  //#endregion

  //#region Overridden methods

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Search',
          style: context.theme.textTheme.headlineMedium,
        ),
      ),
      body: SafeArea(
        child: BlocProvider(
          create: (context) =>
              SearchCharactersBloc(characterRepository: context.read()),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Column(
                spacing: context.theme.spacingTheme.xlg,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      left: context.theme.spacingTheme.lg,
                      right: context.theme.spacingTheme.lg,
                      top: context.theme.spacingTheme.lg,
                    ),
                    child: DSTextField(
                      inputDecoration: const InputDecoration(
                        prefixIcon: Icon(Icons.search),
                      ),
                      onChanged: (value) {
                        context.read<SearchCharactersBloc>().add(
                          SearchCharacterChangedEvent(value),
                        );
                      },
                      clearButtonMode: DSTextFieldClearButtonMode.whileEditing,
                      onClear: () => context.read<SearchCharactersBloc>().add(
                        SearchCharacterDeleteSearchEvent(),
                      ),
                    ),
                  ),
                  _SearchResults(constraints.maxHeight),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  //#endregion
}

class _SearchResults extends StatelessWidget {
  //#region Initializers

  const _SearchResults(this.maxHeight);

  //#endregion

  final double maxHeight;

  //#region Overridden methods

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchCharactersBloc, SearchCharactersState>(
      builder: (context, state) {
        return Expanded(
          child: GestureDetector(
            onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            child: ListView.separated(
              padding: EdgeInsets.only(
                left: context.theme.spacingTheme.lg,
                right: context.theme.spacingTheme.lg,
                top: context.theme.spacingTheme.xlg,
              ),
              itemCount: state.searches.isEmpty ? 1 : state.searches.length,
              itemBuilder: (context, index) {
                return state.searches.isEmpty
                    ? _PlaceholderView(maxHeight: maxHeight)
                    : _CharacterCard(character: state.searches[index]);
              },
              separatorBuilder: (context, index) {
                return SizedBox(height: context.theme.spacingTheme.xlg);
              },
            ),
          ),
        );
      },
    );
  }

  //#endregion
}

class _CharacterCard extends StatelessWidget {
  //#region Initializer

  const _CharacterCard({required this.character});

  //#endregion

  //#region Properties

  /// Represents a superhero or villain with core attributes and nested details.
  final Character character;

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

class _PlaceholderView extends StatelessWidget {
  //#region Initializer

  const _PlaceholderView({required this.maxHeight});

  //#endregion

  /// The maximum height of the content.
  final double maxHeight;

  //#region Overridden methods

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      height: maxHeight,
      child: const Text(
        'The search is empty',
        style: TextStyle(
          color: Colors.white,
        ),
      ),
    );
  }

  //#endregion
}
