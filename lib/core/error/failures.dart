import 'package:equatable/equatable.dart';

/// Base failure class for all application failures
abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

/// Server failure - when the server returns an error
class ServerFailure extends Failure {
  final int? statusCode;

  const ServerFailure({
    required String message,
    this.statusCode,
  }) : super(message);

  @override
  List<Object?> get props => [message, statusCode];
}

/// Network failure - when there's no internet or network error
class NetworkFailure extends Failure {
  const NetworkFailure(String message) : super(message);
}

/// Cache failure - when local cache operation fails
class CacheFailure extends Failure {
  const CacheFailure(String message) : super(message);
}

/// Local storage failure - when storage operation fails
class LocalStorageFailure extends Failure {
  const LocalStorageFailure(String message) : super(message);
}

/// Validation failure - when input validation fails
class ValidationFailure extends Failure {
  const ValidationFailure(String message) : super(message);
}

/// Unauthorized failure - when user is not authenticated
class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure(String message) : super(message);
}

/// Not found failure - when resource is not found
class NotFoundFailure extends Failure {
  const NotFoundFailure(String message) : super(message);
}

/// Generic failure for unknown errors
class GenericFailure extends Failure {
  const GenericFailure(String message) : super(message);
}
