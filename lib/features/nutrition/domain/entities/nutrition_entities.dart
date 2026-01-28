import 'package:equatable/equatable.dart';

enum MealType {
  nonushta, // Breakfast
  tushlik,  // Lunch
  kechkiOvqat // Dinner
}

extension MealTypeExtension on MealType {
  String get displayName {
    switch (this) {
      case MealType.nonushta:
        return 'Nonushta';
      case MealType.tushlik:
        return 'Tushlik';
      case MealType.kechkiOvqat:
        return 'Kechki ovqat';
    }
  }

  static MealType fromString(String value) {
    switch (value.toLowerCase()) {
      case 'nonushta':
        return MealType.nonushta;
      case 'tushlik':
        return MealType.tushlik;
      case 'kechkiovqat':
      case 'kechki ovqat':
        return MealType.kechkiOvqat;
      default:
        return MealType.tushlik;
    }
  }
}

enum MealStatus {
  pending,   // Pending review
  approved,  // Approved
  rejected   // Rejected
}

extension MealStatusExtension on MealStatus {
  String get displayName {
    switch (this) {
      case MealStatus.pending:
        return 'Kutilmoqda';
      case MealStatus.approved:
        return 'Tasdiq';
      case MealStatus.rejected:
        return 'Qayt';
    }
  }

  static MealStatus fromString(String value) {
    switch (value.toLowerCase()) {
      case 'pending':
        return MealStatus.pending;
      case 'approved':
      case 'tasdiq':
        return MealStatus.approved;
      case 'rejected':
      case 'qayt':
        return MealStatus.rejected;
      default:
        return MealStatus.pending;
    }
  }
}

class MealSubmissionEntity extends Equatable {
  final String id;
  final String studentId;
  final String studentName;
  final MealType mealType;
  final DateTime timestamp;
  final String imageUrl;
  final MealStatus status;
  final String? comment;
  final String? rejectionReason;

  const MealSubmissionEntity({
    required this.id,
    required this.studentId,
    required this.studentName,
    required this.mealType,
    required this.timestamp,
    required this.imageUrl,
    required this.status,
    this.comment,
    this.rejectionReason,
  });

  @override
  List<Object?> get props => [
    id,
    studentId,
    studentName,
    mealType,
    timestamp,
    imageUrl,
    status,
    comment,
    rejectionReason,
  ];

  MealSubmissionEntity copyWith({
    String? id,
    String? studentId,
    String? studentName,
    MealType? mealType,
    DateTime? timestamp,
    String? imageUrl,
    MealStatus? status,
    String? comment,
    String? rejectionReason,
  }) {
    return MealSubmissionEntity(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      studentName: studentName ?? this.studentName,
      mealType: mealType ?? this.mealType,
      timestamp: timestamp ?? this.timestamp,
      imageUrl: imageUrl ?? this.imageUrl,
      status: status ?? this.status,
      comment: comment ?? this.comment,
      rejectionReason: rejectionReason ?? this.rejectionReason,
    );
  }
}
