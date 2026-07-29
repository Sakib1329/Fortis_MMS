sealed class AppError {
  final String message;
  final StackTrace? stackTrace;
  final int? statusCode;

  const AppError({
    required this.message,
    this.stackTrace,
    this.statusCode,
  });

  factory AppError.network(
    String message, {
    int? statusCode,
    StackTrace? st,
  }) = NetworkError;

  factory AppError.server(
    String message, {
    int? statusCode,
    StackTrace? st,
  }) = ServerError;

  factory AppError.unauthorized({StackTrace? st}) = UnauthorizedError;

  factory AppError.notFound(String message, {StackTrace? st}) =
      NotFoundError;

  factory AppError.validation(
    String message, {
    Map<String, List<String>>? errors,
  }) = ValidationError;

  factory AppError.cache(String message, {StackTrace? st}) = CacheError;

  factory AppError.unknown(String message, [StackTrace? st]) =
      UnknownError;

  bool get isUnauthorized => this is UnauthorizedError;
  bool get isNetwork => this is NetworkError;
  bool get isValidation => this is ValidationError;
}

class NetworkError extends AppError {
  const NetworkError(
    String message, {
    super.statusCode,
    StackTrace? st,
  }) : super(
          message: message,
          stackTrace: st,
        );
}

class ServerError extends AppError {
  const ServerError(
    String message, {
    super.statusCode,
    StackTrace? st,
  }) : super(
          message: message,
          stackTrace: st,
        );
}

class UnauthorizedError extends AppError {
  const UnauthorizedError({StackTrace? st})
      : super(
          message: 'Unauthorized. Please log in again.',
          stackTrace: st,
        );
}

class NotFoundError extends AppError {
  const NotFoundError(String message, {StackTrace? st})
      : super(message: message, stackTrace: st);
}

class ValidationError extends AppError {
  final Map<String, List<String>>? errors;
  const ValidationError(String message, {this.errors})
      : super(message: message);
}

class CacheError extends AppError {
  const CacheError(String message, {StackTrace? st})
      : super(message: message, stackTrace: st);
}

class UnknownError extends AppError {
  const UnknownError(String message, [StackTrace? st])
      : super(message: message, stackTrace: st);
}
