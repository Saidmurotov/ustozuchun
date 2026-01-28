import 'package:json_annotation/json_annotation.dart';
import 'package:aqlli_maktab/features/nutrition/domain/entities/nutrition_entities.dart';

part 'meal_submission_model.g.dart';

@JsonSerializable()
class MealSubmissionModel extends MealSubmissionEntity {
  @JsonKey(name: 'id')
  final String modelId;

  @JsonKey(name: 'student_id')
  final String modelStudentId;

  @JsonKey(name: 'student_name')
  final String modelStudentName;

  @JsonKey(name: 'meal_type')
  final String mealTypeString;

  @JsonKey(name: 'timestamp')
  final String timestampString;

  @JsonKey(name: 'image_url')
  final String modelImageUrl;

  @JsonKey(name: 'status')
  final String statusString;

  @JsonKey(name: 'comment')
  final String? modelComment;

  @JsonKey(name: 'rejection_reason')
  final String? modelRejectionReason;

  MealSubmissionModel({
    required this.modelId,
    required this.modelStudentId,
    required this.modelStudentName,
    required this.mealTypeString,
    required this.timestampString,
    required this.modelImageUrl,
    required this.statusString,
    this.modelComment,
    this.modelRejectionReason,
  }) : super(
    id: modelId,
    studentId: modelStudentId,
    studentName: modelStudentName,
    mealType: MealTypeExtension.fromString(mealTypeString),
    timestamp: DateTime.parse(timestampString),
    imageUrl: modelImageUrl,
    status: MealStatusExtension.fromString(statusString),
    comment: modelComment,
    rejectionReason: modelRejectionReason,
  );

  factory MealSubmissionModel.fromJson(Map<String, dynamic> json) =>
      _$MealSubmissionModelFromJson(json);

  Map<String, dynamic> toJson() => _$MealSubmissionModelToJson(this);

  MealSubmissionModel copyWith({
    String? id,
    String? studentId,
    String? studentName,
    String? mealType,
    String? timestamp,
    String? imageUrl,
    String? status,
    String? comment,
    String? rejectionReason,
  }) {
    return MealSubmissionModel(
      modelId: id ?? modelId,
      modelStudentId: studentId ?? modelStudentId,
      modelStudentName: studentName ?? modelStudentName,
      mealTypeString: mealType ?? mealTypeString,
      timestampString: timestamp ?? timestampString,
      modelImageUrl: imageUrl ?? modelImageUrl,
      statusString: status ?? statusString,
      modelComment: comment ?? modelComment,
      modelRejectionReason: rejectionReason ?? modelRejectionReason,
    );
  }
}
