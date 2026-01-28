/// Base exception class for all application errors
abstract class AppException implements Exception {
  final String message;

  AppException(this.message);

  @override
  String toString() => message;
}

/// Exception thrown when network operation fails
class NetworkException extends AppException {
  NetworkException(String message) : super(message);
}

/// Exception thrown when server returns an error
class ServerException extends AppException {
  final int? statusCode;

  ServerException({
    required String message,
    this.statusCode,
  }) : super(message);
}

/// Exception thrown for cache-related errors
class CacheException extends AppException {
  CacheException(String message) : super(message);
}

/// Exception thrown when local storage operation fails
class LocalStorageException extends AppException {
  LocalStorageException(String message) : super(message);
}

/// Exception thrown when validation fails
class ValidationException extends AppException {
  ValidationException(String message) : super(message);
}
