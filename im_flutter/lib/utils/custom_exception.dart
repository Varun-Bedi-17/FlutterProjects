import 'dart:async';
import 'dart:io';

class CustomException implements Exception {
  final String message;
  final ExceptionType type;

  CustomException(this.message, this.type);

  @override
  String toString() {
    return message;
  }
}

enum ExceptionType {
  networkError,
  timeout,
  serverError,
  formatError,
  unknownError,
}

class ErrorHandler {
  static CustomException handleError(dynamic error) {
    if (error is SocketException) {
      return CustomException(
        'No internet connection',
        ExceptionType.networkError,
      );
    }
    else if (error is TimeoutException) {
      return CustomException(
        'The connection has timed out, please try again later',
        ExceptionType.timeout,
      );
    } else if (error is HttpException) {
      return CustomException(
        'Could not retrieve data from the server',
        ExceptionType.serverError,
      );
    } else if (error is FormatException) {
      return CustomException(
        'Invalid response format',
        ExceptionType.formatError,
      );
    } else {
      return CustomException(
        'An unexpected error occurred',
        ExceptionType.unknownError,
      );
    }
  }
}
