import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'attachment_entry.g.dart';

/// {@template attachment_entry}
/// Model representing a file attachment.
/// {@endtemplate}
@JsonSerializable()
class AttachmentEntry extends Equatable {
  //#endregion

  //#region Initializers

  /// {@macro attachment_entry}
  const AttachmentEntry({
    required this.url,
  });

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

  /// An empty value for this [AttachmentEntry].
  static final empty = AttachmentEntry(
    url: Uri.parse('https://www.superhero.com/'),
  );

  //#endregion

  //#region JsonSerializable

  /// {@macro attachment_entry}
  static AttachmentEntry fromJson(Map<String, dynamic> json) =>
      _$AttachmentEntryFromJson(json);

  /// {@macro attachment_entry}
  Map<String, dynamic> toJson() => _$AttachmentEntryToJson(this);

  //#endregion
}
