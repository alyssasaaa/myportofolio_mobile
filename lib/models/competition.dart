import 'package:json_annotation/json_annotation.dart';

part 'competition.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class Competition {
  const Competition({
    required this.title,
    required this.organizer,
    required this.description,
    required this.achievement,
    required this.competitionType,
    required this.competitionDate,
    this.participationType = 'individual',
    this.projectUrl = '',
    this.projectImageUrl = '',
    this.id,
    this.createdAt,
    this.starCount = 0,
    this.isStarred = false,
    this.starredByNames = '',
  });

  final String title, organizer, description, achievement;
  final String competitionType, competitionDate, participationType;
  final String projectUrl, projectImageUrl;

  @JsonKey(includeToJson: false)
  final String? id;

  @JsonKey(includeToJson: false)
  final DateTime? createdAt;

  @JsonKey(includeToJson: false)
  final int starCount;

  @JsonKey(includeToJson: false)
  final bool isStarred;

  @JsonKey(includeToJson: false)
  final String starredByNames;

  factory Competition.fromJson(Map<String, dynamic> json) =>
      _$CompetitionFromJson(json);
  Map<String, dynamic> toJson() => _$CompetitionToJson(this);
}
