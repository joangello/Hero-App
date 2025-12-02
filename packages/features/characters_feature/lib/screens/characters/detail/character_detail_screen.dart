import 'package:character_api/character_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:utility/data_types/data_load_status.dart';

import 'bloc/character_detail_bloc.dart';

/// {@template character_detail_screen}

/// {@endtemplate}
class CharacterDetailScreen extends StatelessWidget {
  //#region Initializer

  /// {@macro character_detail_screen}
  const CharacterDetailScreen({required this.id, super.key});

  //#endregion

  //#region Properties

  /// The unique identifier of the pet whose details should be fetched.
  final String id;

  //#endregion

  //#region Overridden methods

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: BlocProvider(
        create: (context) {
          return CharacterDetailBloc(characterRepository: context.read())
            ..add(CharacterDetailRetrieveRequestedEvent(id));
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
      buildWhen: (previous, current) => previous.status != current.status,
      builder: (context, state) {
        if (state.character != Character.empty) {
          return Center(child: Text(state.character.name));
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
