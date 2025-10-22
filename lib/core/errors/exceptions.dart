import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:photo_paint/core/errors/failure.dart';

class ServerException extends Equatable implements Failure {
  const ServerException({required this.message});

  @override
  final String message;

  @override
  List<Object?> get props => [message];
}

class FirebaseException extends ServerException {
  const FirebaseException({required super.message});
}

class APIException extends ServerException {
  const APIException({required super.message, required this.statusCode});

  final int statusCode;
}

class NoInternetException extends ServerException {
  const NoInternetException() : super(message: 'No internet connection');
}

class FirebaseDatabaseException extends FirebaseException {
  const FirebaseDatabaseException({required super.message});

  factory FirebaseDatabaseException.fromCode(String code) {
    switch (code) {
      case 'permission-denied':
        return const FirebaseDatabaseException(
          message: 'Нет доступа',
        );
      default:
        return const FirebaseDatabaseException(message: '');
    }
  }
}

class SignUpWithEmailAndPasswordException extends FirebaseException {
  const SignUpWithEmailAndPasswordException({required super.message});

  factory SignUpWithEmailAndPasswordException.fromCode(String code) {
    switch (code) {
      case 'invalid-email':
        return const SignUpWithEmailAndPasswordException(
          message: 'Адрес электронной почты имеет неверный формат.',
        );
      case 'user-disabled':
        return const SignUpWithEmailAndPasswordException(
          message: 'Этот пользователь был отключен.',
        );
      case 'email-already-in-use':
        return const SignUpWithEmailAndPasswordException(
          message: 'Пользователь уже существует.',
        );
      default:
        return const SignUpWithEmailAndPasswordException(message: '');
    }
  }
}

class LogInWithEmailAndPasswordException extends FirebaseException {
  const LogInWithEmailAndPasswordException({required super.message});

  factory LogInWithEmailAndPasswordException.fromCode(String code) {
    switch (code) {
      case 'invalid-email':
        return const LogInWithEmailAndPasswordException(
          message: 'Адрес электронной почты имеет неверный формат.',
        );
      case 'user-disabled':
        return const LogInWithEmailAndPasswordException(
          message: 'Этот пользователь был отключен.',
        );
      case 'user-not-found':
        return const LogInWithEmailAndPasswordException(
          message: 'Пользователь с таким email не найден.',
        );
      case 'wrong-password':
        return const LogInWithEmailAndPasswordException(
          message: 'Неверный пароль. Попробуйте еще раз.',
        );
      case 'too-many-requests':
        return const LogInWithEmailAndPasswordException(
          message: 'Много попыток входа. Попробуйте позже.',
        );
      default:
        return const LogInWithEmailAndPasswordException(message: "");
    }
  }
}

APIException convertDioErrorToFailure(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionError:
      return const APIException(message: 'Connection error', statusCode: 500);
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
      return const APIException(message: 'Connection timeout', statusCode: 408);
    case DioExceptionType.badResponse:
      return APIException(
        message: _parseErrorMessage(e.response?.data),
        statusCode: e.response?.statusCode ?? 500,
      );
    case DioExceptionType.cancel:
      return const APIException(message: 'Request cancelled', statusCode: 499);
    default:
      return APIException(
        message: 'Network error: ${e.message}',
        statusCode: 500,
      );
  }
}

String _parseErrorMessage(dynamic data) {
  if (data == null) return 'Unknown error';

  if (data is Map<String, dynamic>) {
    return data['message'] ?? data['error'] ?? 'Unknown server error';
  }

  if (data is String) {
    return data;
  }

  return 'Unknown error occurred';
}
