import 'package:character_api/repository/character/models/character/character.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:utility/utility.dart';

import '../../../routes/routes.dart';
import 'bloc/characters_bloc.dart';

/// {@template characters_screen}
/// A [StatelessWidget] that renders the Pets screen and initiates the
/// process of retrieving the list of pets associated with the authenticated
/// user.
/// error message, or a list of pet names based on the current.
/// {@endtemplate}
class CharactersScreen extends StatelessWidget {
  //#region Initializer

  /// {@macro characters_screen}
  const CharactersScreen({super.key});

  //#endregion

  //#region Overridden methods

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Characters',
          style: context.theme.textTheme.headlineMedium,
        ),
        actions: [
          IconButton(
            onPressed: () => {},
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: BlocProvider(
        create: (context) {
          return CharactersBloc(
              characterRepository: context.read(),
              favoritesRepository: context.read(),
            )
            ..add(const CharactersRetrieveRequestedEvent())
            ..add(const CharactersSubscribeToFavoriteUpdatesEvent());
        },
        child: const _Body(),
      ),
    );
  }

  //#endregion
}

class _Body extends StatefulWidget {
  //#region Initializer

  const _Body();

  @override
  State<_Body> createState() => _BodyState();
}

class _BodyState extends State<_Body> {
  final _scrollController = ScrollController();

  //#region Overridden methods

  @override
  void initState() {
    _scrollController.addListener(_onScroll);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CharactersBloc, CharactersState>(
      buildWhen: (previous, current) => previous.status != current.status,
      builder: (context, state) {
        if (state.characters.isNotEmpty) {
          return LayoutBuilder(
            builder: (context, constraints) {
              return GridView.builder(
                controller: _scrollController,
                padding: EdgeInsets.symmetric(
                  horizontal: context.theme.spacingTheme.lg,
                ).copyWith(top: context.theme.spacingTheme.xlg),
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  childAspectRatio: 3 / 2,
                  crossAxisSpacing: 20,
                  mainAxisExtent: 326,
                  mainAxisSpacing: 10,
                  maxCrossAxisExtent: 200,
                ),
                itemCount: state.characters.length,
                itemBuilder: (context, index) {
                  return _PaginationContent(
                    index: index,
                    maxHeight: constraints.maxHeight,
                  );
                },
              );
            },
          );
        }

        if (state.status == DataLoadStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.status == DataLoadStatus.failure) {
          return const Center(child: Text('Error'));
        }

        return const SizedBox.shrink();
      },
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  //#endregion

  //#region Private methods

  void _onScroll() {
    if (_isBottom) {
      context.read<CharactersBloc>().add(
        const CharactersRetrieveRequestedEvent(),
      );
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  //#endregion
}

class _PaginationContent extends StatelessWidget {
  //#region Initializers

  const _PaginationContent({required this.index, required this.maxHeight});

  //#endregion

  /// The index of the content.
  final int index;

  /// The maximum height of the content.
  final double maxHeight;

  //#region Overridden methods

  @override
  Widget build(BuildContext context) {
    final state = context.select((CharactersBloc bloc) => bloc.state);

    return Builder(
      builder: (context) {
        if (index < state.characters.length) {
          return _CharacterCard(
            character: state.characters[index],
            onFavoriteToggle: (characterId) {
              context.read<CharactersBloc>().add(
                CharactersFavoriteToggledEvent(characterId),
              );
            },
          );
        }

        if (state.status == DataLoadStatus.loading) {
          return Container(
            alignment: Alignment.center,
            height: state.characters.isEmpty ? maxHeight : null,
            child: const CircularProgressIndicator(),
          );
        }

        if (state.status == DataLoadStatus.failure) {
          return _PlaceholderView(
            maxHeight: maxHeight,
            message: 'Fail to load more content',
          );
        }

        if (state.characters.isEmpty &&
            state.status == DataLoadStatus.success) {
          return _PlaceholderView(
            maxHeight: maxHeight,
            message: 'No characters available',
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  //#endregion
}

class _PlaceholderView extends StatelessWidget {
  //#region Initializers

  const _PlaceholderView({required this.maxHeight, required this.message});

  //#endregion

  /// The maximum height of the content.
  final double maxHeight;

  /// The message to display.
  final String message;

  //#region Overridden methods

  @override
  Widget build(BuildContext context) {
    final state = context.select((CharactersBloc bloc) => bloc.state);

    return FractionallySizedBox(
      widthFactor: 0.8,
      child: Container(
        alignment: Alignment.center,
        height: state.characters.isEmpty ? maxHeight : null,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.list),
            SizedBox(height: context.theme.spacingTheme.xxlg),
            Text(message, textAlign: TextAlign.center),
          ],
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
        contentPadding: EdgeInsets.only(
          left: context.theme.spacingTheme.xs,
          right: context.theme.spacingTheme.xs,
          top: context.theme.spacingTheme.xs,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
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
                    height: 250,
                    width: 250,
                    fit: BoxFit.cover,
                  );
                },
                key: UniqueKey(),
                package: 'characters_feature',
                height: 250,
                width: 250,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 5),
            Column(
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
                            fontSize: 14,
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
                        size: 26,
                      ),
                      onTap: () => onFavoriteToggle.call(character.id),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  //#endregion
}
