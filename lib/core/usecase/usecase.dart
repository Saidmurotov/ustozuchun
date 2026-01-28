import 'package:equatable/equatable.dart';

/// Base abstract usecase class
/// Every usecase should inherit from this class
/// [Type] - The return type of the usecase
/// [Params] - The parameters the usecase needs
abstract class UseCase<Type, Params> {
  Future<Type> call(Params params);
}

/// Usecase that doesn't require any parameters
abstract class UseCaseNoParams<Type> {
  Future<Type> call();
}

/// Empty parameters class to be used with usecases that don't need parameters
class NoParams extends Equatable {
  const NoParams();

  @override
  List<Object?> get props => [];
}
