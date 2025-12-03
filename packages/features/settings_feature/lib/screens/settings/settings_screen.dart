import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:utility/utility.dart';

import 'bloc/settings_bloc.dart';

/// {@template settings_screen}

/// {@endtemplate}
class SettingsScreen extends StatelessWidget {
  //#region Initializer

  /// {@macro settings_screen}
  const SettingsScreen({super.key});

  //#endregion

  //#region Overridden methods

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings', style: context.theme.textTheme.headlineMedium),
      ),
      body: BlocListener<SettingsBloc, SettingsState>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: (context, state) {
          if (state.status == DataLoadStatus.failure) {
            DSSnackBar(message: state.errorReason).show(context);
          }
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
    final theme = context.theme;

    return ListView.separated(
      padding: EdgeInsets.all(theme.spacingTheme.xlg),
      itemCount: SettingOption.values.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return const SizedBox.shrink();
        }

        if (index == 1) {
          return const _ThemeModeSelector();
        }

        return const SizedBox.shrink();
      },
      separatorBuilder: (context, index) {
        if (index == 0) {
          return SizedBox(height: theme.spacingTheme.xlg);
        }

        return const Divider();
      },
    );
  }

  //#endregion
}

class _ListTile extends StatelessWidget {
  //#region Initializer

  const _ListTile({required this.settingOption});

  //#endregion

  //#region Properties

  final SettingOption settingOption;

  //#endregion

  //#region Overridden methods

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return DSCard(
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: theme.sizeTheme.x12),
        child: InkWell(
          onTap: () => context.pushNamed(settingOption.screenName),
          child: Row(
            spacing: theme.spacingTheme.sm,
            children: [
              DSSvgIcon(settingOption.icon),
              Text(settingOption.localized(context)),
            ],
          ),
        ),
      ),
    );
  }

  //#endregion
}

class _ProfileView extends StatelessWidget {
  //#region Initializer

  const _ProfileView();

  //#endregion

  //#region Overridden methods

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: theme.spacingTheme.xs,
      children: [
        Row(
          spacing: theme.spacingTheme.lg,
          children: const [CircleAvatar(), Text('Jose Lopez')],
        ),
        DSTextButton('Editar Perfil', onPressed: () {}),
      ],
    );
  }

  //#endregion
}

class _ThemeModeSelector extends StatelessWidget {
  //#region Initializer

  const _ThemeModeSelector();

  //#endregion

  //#region Overridden methods

  @override
  Widget build(BuildContext context) {
    final themeMode = context.select(
      (SettingsBloc bloc) => bloc.state.themeMode,
    );
    final isLight = themeMode == ThemeMode.light;

    return DSCard(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            SettingOption.themeMode.localized(context),
            style: context.theme.textTheme.labelLarge,
          ),
          Switch(
            value: isLight,
            onChanged: (value) => context.read<SettingsBloc>().add(
              SettingsThemeModeChangedEvent(
                value ? ThemeMode.light : ThemeMode.dark,
              ),
            ),
          ),
        ],
      ),
    );
  }

  //#endregion
}
