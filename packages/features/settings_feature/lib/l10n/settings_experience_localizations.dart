import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'settings_experience_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of SettingsExperienceLocalizations
/// returned by `SettingsExperienceLocalizations.of(context)`.
///
/// Applications need to include `SettingsExperienceLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/settings_experience_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: SettingsExperienceLocalizations.localizationsDelegates,
///   supportedLocales: SettingsExperienceLocalizations.supportedLocales,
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
/// be consistent with the languages listed in the SettingsExperienceLocalizations.supportedLocales
/// property.
abstract class SettingsExperienceLocalizations {
  SettingsExperienceLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static SettingsExperienceLocalizations of(BuildContext context) {
    return Localizations.of<SettingsExperienceLocalizations>(
      context,
      SettingsExperienceLocalizations,
    )!;
  }

  static const LocalizationsDelegate<SettingsExperienceLocalizations> delegate =
      _SettingsExperienceLocalizationsDelegate();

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

  /// Label for birthdate input
  ///
  /// In es, this message translates to:
  /// **'Fecha de nacimiento'**
  String get birthdate;

  /// Label for document type selection
  ///
  /// In es, this message translates to:
  /// **'Tipo de documento'**
  String get documentType;

  /// Label for gender selection
  ///
  /// In es, this message translates to:
  /// **'Género'**
  String get gender;

  /// Label for identification number input
  ///
  /// In es, this message translates to:
  /// **'Número de documento'**
  String get identificationNumber;

  /// Error message for invalid birthdate
  ///
  /// In es, this message translates to:
  /// **'Selecciona una fecha de nacimiento valida.'**
  String get invalidBirthdate;

  /// Error message for invalid first name
  ///
  /// In es, this message translates to:
  /// **'Escribe un nombre válido.'**
  String get invalidFirstName;

  /// Error message for invalid identification
  ///
  /// In es, this message translates to:
  /// **'Escribe un numero de documento válido.'**
  String get invalidIdentification;

  /// Error message for invalid last name
  ///
  /// In es, this message translates to:
  /// **'Escribe un apellido válido.'**
  String get invalidLastName;

  /// Error message for invalid phone number
  ///
  /// In es, this message translates to:
  /// **'Debes ingresar un número de teléfono válido.'**
  String get invalidPhoneNumber;

  /// Label for last name input
  ///
  /// In es, this message translates to:
  /// **'Apellido'**
  String get lastName;

  /// Label for first name input
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get name;

  /// Label for phone number input
  ///
  /// In es, this message translates to:
  /// **'Número de teléfono'**
  String get phoneNumber;

  /// Label for saving an action
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get save;

  /// Error message for invalid gender
  ///
  /// In es, this message translates to:
  /// **'Debes seleccionar un genero'**
  String get selectAGender;

  /// Error message for invalid identification type
  ///
  /// In es, this message translates to:
  /// **'Debes seleccionar un tipo de documento'**
  String get selectAnIdentificationType;

  /// Label for document type selection
  ///
  /// In es, this message translates to:
  /// **'Tipo'**
  String get type;
}

class _SettingsExperienceLocalizationsDelegate
    extends LocalizationsDelegate<SettingsExperienceLocalizations> {
  const _SettingsExperienceLocalizationsDelegate();

  @override
  Future<SettingsExperienceLocalizations> load(Locale locale) {
    return SynchronousFuture<SettingsExperienceLocalizations>(
      lookupSettingsExperienceLocalizations(locale),
    );
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['es'].contains(locale.languageCode);

  @override
  bool shouldReload(_SettingsExperienceLocalizationsDelegate old) => false;
}

SettingsExperienceLocalizations lookupSettingsExperienceLocalizations(
  Locale locale,
) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'es':
      return SettingsExperienceLocalizationsEs();
  }

  throw FlutterError(
    'SettingsExperienceLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
