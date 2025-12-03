import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'characters_feature_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of CharactersFeatureLocalizations
/// returned by `CharactersFeatureLocalizations.of(context)`.
///
/// Applications need to include `CharactersFeatureLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/characters_feature_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: CharactersFeatureLocalizations.localizationsDelegates,
///   supportedLocales: CharactersFeatureLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the CharactersFeatureLocalizations.supportedLocales
/// property.
abstract class CharactersFeatureLocalizations {
  CharactersFeatureLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static CharactersFeatureLocalizations of(BuildContext context) {
    return Localizations.of<CharactersFeatureLocalizations>(
      context,
      CharactersFeatureLocalizations,
    )!;
  }

  static const LocalizationsDelegate<CharactersFeatureLocalizations> delegate =
      _CharactersFeatureLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('es')];

  /// Search copy.
  ///
  /// In es, this message translates to:
  /// **'Buscar'**
  String get search;

  /// Displays a copy for selecting an allergy.
  ///
  /// In es, this message translates to:
  /// **'Selecciona una alergia'**
  String get selectAnAllergy;
}

class _CharactersFeatureLocalizationsDelegate
    extends LocalizationsDelegate<CharactersFeatureLocalizations> {
  const _CharactersFeatureLocalizationsDelegate();

  @override
  Future<CharactersFeatureLocalizations> load(Locale locale) {
    return SynchronousFuture<CharactersFeatureLocalizations>(
      lookupCharactersFeatureLocalizations(locale),
    );
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['es'].contains(locale.languageCode);

  @override
  bool shouldReload(_CharactersFeatureLocalizationsDelegate old) => false;
}

CharactersFeatureLocalizations lookupCharactersFeatureLocalizations(
  Locale locale,
) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'es':
      return CharactersFeatureLocalizationsEs();
  }

  throw FlutterError(
    'CharactersFeatureLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
