import 'package:equatable/equatable.dart';

class PendingTaskEntity extends Equatable {
  final String id;
  final String title;
  final int count;

  const PendingTaskEntity({
    required this.id,
    required this.title,
    required this.count,
  });

  @override
  List<Object?> get props => [id, title, count];
}
