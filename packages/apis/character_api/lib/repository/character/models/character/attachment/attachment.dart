import 'package:equatable/equatable.dart';

import '../../../../../resource/character/models/models.dart';

/// {@template attachment}
/// Model representing a file attachment.
/// {@endtemplate}
class Attachment extends Equatable {
  //#endregion

  //#region Initializers

  /// {@macro attachment}
  const Attachment({
    required this.url,
  });

  /// {@macro attachment}
  factory Attachment.fromEntry(AttachmentEntry entry) {
    return Attachment(url: entry.url);
  }

  //#endregion

  /// The url of the file.
  final Uri url;

  //#region Equatable

  /// The list of properties that will be used to determine whether
  /// two instances are equal.
  @override
  List<Object?> get props => [
    url,
  ];

  //#endregion

  //#region Static methods

  /// An empty value for this [Attachment].
  static final empty = Attachment(
    url: Uri.parse('https://www.superhero.com/'),
  );

  //#endregion
}
