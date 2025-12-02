import 'package:character_api/character_api.dart';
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
        actions: [
          IconButton(
            onPressed: () => {},
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: BlocProvider(
        create: (context) {
          return CharactersBloc(characterRepository: context.read())
            ..add(const CharactersRetrieveRequestedEvent());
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
  late ScrollController _controller;

  //#region Overridden methods

  @override
  void initState() {
    _controller = ScrollController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CharactersBloc, CharactersState>(
      buildWhen: (previous, current) => previous.status != current.status,
      builder: (context, state) {
        if (state.characters.isNotEmpty) {
          return NotificationListener(
            onNotification: (Notification notification) =>
                _onScrollNotification(
                  notification,
                  state.status,
                ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return GridView.builder(
                  controller: _controller,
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
            ),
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

  //#endregion

  //#region Private methods

  bool _onScrollNotification(
    Notification? notification,
    DataLoadStatus status,
  ) {
    if (status == DataLoadStatus.failure) return true;

    if (_controller.position.pixels == _controller.position.maxScrollExtent) {
      context.read<CharactersBloc>().add(
        const CharactersRetrieveRequestedEvent(),
      );
      return true;
    }

    return false;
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
          return _CharacterCard(character: state.characters[index]);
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

class _CharacterCard extends StatelessWidget {
  //#region Initializer

  const _CharacterCard({required this.character});

  //#endregion

  //#region Properties

  final Character character;

  //#endregion

  //#region Overridden methods

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.pushNamed(
          characterDetailScreen,
          pathParameters: {'id': character.id},
        );
      },
      child: Text(character.name),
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
