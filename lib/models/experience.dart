import 'package:json_annotation/json_annotation.dart';

part 'experience.g.dart';

/// Portfolio Experience synchronized with the Django REST Framework API.
@JsonSerializable(fieldRename: FieldRename.snake)
class Experience {
  Experience({
    this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.startedAt,
    this.endedAt,
    this.thumbnail,
  });

  factory Experience.fromJson(Map<String, dynamic> json) =>
      _$ExperienceFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;
  final String title;
  final String description;
  final String category;
  final DateTime startedAt;
  final DateTime? endedAt;
  final String? thumbnail;

  Map<String, dynamic> toJson() => _$ExperienceToJson(this);
}
