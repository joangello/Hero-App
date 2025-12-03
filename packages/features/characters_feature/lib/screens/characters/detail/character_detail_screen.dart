import 'package:character_api/character_api.dart';
import 'package:design_system/extensions/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:utility/data_types/data_load_status.dart';
import 'package:utility/extensions/string_extension.dart';

import 'bloc/character_detail_bloc.dart';

/// {@template character_detail_screen}

/// {@endtemplate}
class CharacterDetailScreen extends StatelessWidget {
  //#region Initializer

  /// {@macro character_detail_screen}
  const CharacterDetailScreen({
    required this.id,
    required this.name,
    super.key,
  });

  //#endregion

  //#region Properties

  /// The unique identifier of the pet whose details should be fetched.
  final int id;

  /// The name of the character.
  final String name;

  //#endregion

  //#region Overridden methods

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          name.toCapitalized(),
          style: context.theme.textTheme.headlineMedium,
        ),
      ),
      body: BlocProvider(
        create: (context) {
          return CharacterDetailBloc(
              characterRepository: context.read(),
              favoritesRepository: context.read(),
            )
            ..add(CharacterDetailRetrieveRequestedEvent(id))
            ..add(const CharacterDetailSubscribeToFavoriteUpdatesEvent());
        },
        child: const _Body(),
      ),
    );
  }

  //#endregion
}

class _Body extends StatelessWidget {
  //#region Initializer

  const _Body();

  //#endregion

  //#region Overridden methods

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CharacterDetailBloc, CharacterDetailState>(
      builder: (context, state) {
        if (state.character != Character.empty) {
          return _CharacterView(character: state.character);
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

  //#endregion
}

class _CharacterView extends StatelessWidget {
  //#region Initializer

  const _CharacterView({required this.character});

  //#endregion

  //#region Properties

  /// Represents a superhero or villain with core attributes and nested details.
  final Character character;

  //#endregion

  //#region Overridden methods

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: context.theme.spacingTheme.lg,
        right: context.theme.spacingTheme.lg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        spacing: context.theme.spacingTheme.md,
        children: [
          _Header(character),
          _StatBar(
            label: 'Intelligence',
            value: character.powerstats.intelligence,
          ),
          _StatBar(label: 'Strength', value: character.powerstats.strength),
          _StatBar(label: 'Speed', value: character.powerstats.speed),
          _StatBar(label: 'Durability', value: character.powerstats.durability),
          _StatBar(label: 'Power', value: character.powerstats.power),
          _StatBar(label: 'Combat', value: character.powerstats.combat),
        ],
      ),
    );
  }

  //#endregion
}

class _Header extends StatelessWidget {
  //#region Initializer

  const _Header(this.character);

  //#endregion

  final Character character;

  //#region Overridden methods

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final imageAsset =
        'assets/images/${character.id}-${character.characterName}.jpg';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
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
                height: size.height * 0.3,
                width: double.infinity,
                fit: BoxFit.cover,
              );
            },
            key: UniqueKey(),
            package: 'characters_feature',
            height: size.height * 0.3,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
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
                character.isFavorite ? Icons.favorite : Icons.favorite_border,
                color: context.theme.dsColorScheme.error,
                size: 40,
              ),
              onTap: () => context.read<CharacterDetailBloc>().add(
                CharacterDetailFavoriteToggledEvent(character.id),
              ),
            ),
          ],
        ),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            if (character.biography.publisher.isNotEmpty)
              _InfoTag(
                character.biography.publisher,
                color: context.theme.dsColorScheme.primary,
              ),
            if (character.biography.alignment.name.isNotEmpty)
              _InfoTag(
                character.biography.alignment.name,
                color: context.theme.dsColorScheme.primary,
              ),
            if (character.appearance.gender.name.isNotEmpty)
              _InfoTag(
                character.appearance.gender.name,
                color: context.theme.dsColorScheme.primary,
              ),
          ],
        ),
      ],
    );
  }

  //#endregion
}

class _InfoTag extends StatelessWidget {
  //#region Initializer

  const _InfoTag(this.label, {required this.color});

  //#endregion

  final MaterialColor color;

  final String label;

  //#region Overridden methods

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      widthFactor: 1,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: context.theme.sizeTheme.xxlg,
          minWidth: context.theme.sizeTheme.x21,
          maxWidth: context.theme.sizeTheme.x30,
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: Border.all(
              color: color,
            ),
            color: color.shade95,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Padding(
            padding: EdgeInsets.all(context.theme.spacingTheme.sm),
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: context.theme.textTheme.labelMedium?.copyWith(
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  //#endregion
}

class _StatBar extends StatelessWidget {
  //#region Initializer

  const _StatBar({
    required this.label,
    required this.value,
  });

  //#endregion

  final String label;
  final int value;

  //#region Overridden methods

  @override
  Widget build(BuildContext context) {
    final normalized = (value.clamp(0, 100)) / 100.0;

    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: context.theme.spacingTheme.xs,
      ),
      child: Row(
        spacing: context.theme.spacingTheme.sm,
        children: [
          Text(
            label,
            style: context.theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(
                context.theme.spacingTheme.sm,
              ),
              child: LinearProgressIndicator(
                value: normalized,
                minHeight: 8,
              ),
            ),
          ),
          SizedBox(width: context.theme.spacingTheme.sm),
          Text(
            '$value',
            textAlign: TextAlign.right,
            style: context.theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  //#endregion
}
