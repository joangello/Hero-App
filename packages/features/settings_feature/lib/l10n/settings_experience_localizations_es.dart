// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'settings_experience_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class SettingsExperienceLocalizationsEs
    extends SettingsExperienceLocalizations {
  SettingsExperienceLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get birthdate => 'Fecha de nacimiento';

  @override
  String get documentType => 'Tipo de documento';

  @override
  String get gender => 'Género';

  @override
  String get identificationNumber => 'Número de documento';

  @override
  String get invalidBirthdate => 'Selecciona una fecha de nacimiento valida.';

  @override
  String get invalidFirstName => 'Escribe un nombre válido.';

  @override
  String get invalidIdentification => 'Escribe un numero de documento válido.';

  @override
  String get invalidLastName => 'Escribe un apellido válido.';

  @override
  String get invalidPhoneNumber =>
      'Debes ingresar un número de teléfono válido.';

  @override
  String get lastName => 'Apellido';

  @override
  String get name => 'Nombre';

  @override
  String get phoneNumber => 'Número de teléfono';

  @override
  String get save => 'Guardar';

  @override
  String get selectAGender => 'Debes seleccionar un genero';

  @override
  String get selectAnIdentificationType =>
      'Debes seleccionar un tipo de documento';

  @override
  String get type => 'Tipo';
}
