import 'package:character_api/repository/character/repository/character_repository.dart';
import 'package:characters_feature/domain/repository/favorites_repository.dart';
import 'package:characters_feature/routes/routes.dart';
import 'package:characters_feature/screens/characters/favorites/favorite_characters_screen.dart';
import 'package:characters_feature/screens/characters/index/characters_screen.dart';
import 'package:characters_feature/screens/characters/search/search_characters_screen.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:navigator/navigator.dart';
import 'package:settings_feature/domain/repository/theme_repository/theme_repository.dart';
import 'package:settings_feature/routes/routes.dart';
import 'package:settings_feature/screens/settings/bloc/settings_bloc.dart';

import 'main/main_screen.dart';

/// {@template app}
/// The main application widget for the Bones web application.
///
/// This class sets up the global dependencies.
///
/// It also initializes [App] as the main widget tree,
/// which configures routing and theming for the application.
/// {@endtemplate}
class App extends StatefulWidget {
  //#region Initializer

  /// {@macro app}
  const App({
    required this.characterRepository,
    required this.favoritesRepository,
    required this.themeRepository,
    super.key,
  });

  //#endregion

  //#region Properties

  /// A repository responsible for handling user-profile-related data
  /// operations.
  final CharacterRepository characterRepository;

  /// A repository responsible for handling favorites-related data
  /// operations.
  final FavoritesRepository favoritesRepository;

  /// Repository responsible for reading and persisting the current
  /// application [ThemeMode].
  final ThemeRepository themeRepository;

  //#endregion

  //#region Overridden methods

  @override
  State createState() => _AppState();

  //#endregion
}

class _AppState extends State<App> {
  //#region Private Properties

  final _rootNavigatorKey = GlobalKey<NavigatorState>();

  //#endregion

  //#region Lazy Properties

  late IntentLauncher _intentLauncher;
  late GoRouter _router;

  //#endregion

  //#region Overridden methods

  @override
  Widget build(BuildContext context) {
    return InheritedIntentLauncher(
      intentLauncher: _intentLauncher,
      child: MultiRepositoryProvider(
        providers: [
          RepositoryProvider.value(
            value: widget.characterRepository,
          ),
          RepositoryProvider.value(
            value: widget.favoritesRepository,
          ),
          RepositoryProvider.value(
            value: widget.themeRepository,
          ),
        ],
        child: MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) {
                return SettingsBloc(themeRepository: context.read())
                  ..add(const SettingsSubscribeToThemeModeUpdatesEvent());
              },
            ),
          ],
          child: Builder(
            builder: (context) {
              final themeMode = context.select(
                (SettingsBloc bloc) => bloc.state.themeMode,
              );

              return MaterialApp.router(
                title: 'Hero App',
                theme: DSTheme().themeData,
                darkTheme: DSTheme().darkThemeData,
                themeMode: themeMode,
                routerConfig: _router,
                locale: const Locale('es', ''),
                supportedLocales: const [Locale('es', '')],
                localizationsDelegates: const [
                  DefaultMaterialLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                  DesignSystemLocalizations.delegate,
                ],
                builder: (context, child) {
                  return child ?? const SizedBox.shrink();
                },
              );
            },
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();

    _intentLauncher = IntentLauncher();
    _router = GoRouter(
      initialLocation: '/characters-index',
      navigatorKey: _rootNavigatorKey,
      routes: [
        ...CharactersExperience.routes,
        ...SettingsExperience.routes,
        StatefulShellRoute.indexedStack(
          branches: [
            StatefulShellBranch(
              routes: [
                GoRoute(
                  name: charactersScreen,
                  path: '/characters-index',
                  builder: (_, _) => const CharactersScreen(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  name: searchCharactersScreen,
                  path: '/characters-search',
                  builder: (_, _) => const SearchCharactersScreen(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  name: favoriteCharactersScreen,
                  path: '/favorite-characters-index',
                  builder: (_, _) => const FavoriteCharactersScreen(),
                ),
              ],
            ),
            SettingsExperience.statefulShellBranch,
          ],
          builder: (context, state, navigationShell) {
            return MainScreen(navigationShell: navigationShell);
          },
        ),
      ],
      errorPageBuilder: (context, state) => NoTransitionPage(
        child: Scaffold(
          appBar: AppBar(),
          body: Padding(
            padding: EdgeInsets.all(context.theme.sizeTheme.lg),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: context.theme.sizeTheme.xxxxlg,
                children: [
                  Text(
                    '404 - Page not found!',
                    style: context.theme.textTheme.headlineMedium,
                    textAlign: TextAlign.center,
                  ),
                  DSElevatedButton(
                    'Go Home',
                    onPressed: () => {},
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  //#endregion
}
