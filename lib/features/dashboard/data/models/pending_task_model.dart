import 'package:aqlli_maktab/features/dashboard/domain/entities/pending_task_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'pending_task_model.g.dart';

@JsonSerializable()
class PendingTaskModel extends PendingTaskEntity {
  const PendingTaskModel({
    required String id,
    required String title,
    required int count,
  }) : super(
    id: id,
    title: title,
    count: count,
  );

  factory PendingTaskModel.fromJson(Map<String, dynamic> json) =>
      _$PendingTaskModelFromJson(json);

  Map<String, dynamic> toJson() => _$PendingTaskModelToJson(this);

  PendingTaskModel copyWith({
    String? id,
    String? title,
    int? count,
  }) {
    return PendingTaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      count: count ?? this.count,
    );
  }
}
