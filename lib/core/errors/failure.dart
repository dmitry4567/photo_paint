import 'package:equatable/equatable.dart';
import 'exceptions.dart';

abstract class Failure extends Equatable {
  const Failure({required this.message});

  final String message;

  @override
  List<Object?> get props => [message];
}

class FirebaseFailure extends Failure {
  const FirebaseFailure() : super(message: 'Firebase error');
}

class ApiFailure extends Failure {
  const ApiFailure({required super.message, required this.statusCode});

  final int statusCode;

  ApiFailure.fromException(APIException exception)
    : this(message: exception.message, statusCode: exception.statusCode);
}

class NoInternetFailure extends Failure {
  const NoInternetFailure() : super(message: 'No internet connection');
}

class FirebaseDatabaseFailure extends Failure {
  const FirebaseDatabaseFailure({required super.message});

  FirebaseDatabaseFailure.fromException(FirebaseDatabaseException exception)
    : this(message: exception.message);

  factory FirebaseDatabaseFailure.fromCode(String code) {
    final exception = FirebaseDatabaseException.fromCode(code);
    return FirebaseDatabaseFailure.fromException(exception);
  }
}

class SignUpWithEmailAndPasswordFailure extends Failure {
  const SignUpWithEmailAndPasswordFailure({required super.message});

  SignUpWithEmailAndPasswordFailure.fromException(
    SignUpWithEmailAndPasswordException exception,
  ) : this(message: exception.message);

  factory SignUpWithEmailAndPasswordFailure.fromCode(String code) {
    final exception = SignUpWithEmailAndPasswordException.fromCode(code);
    return SignUpWithEmailAndPasswordFailure.fromException(exception);
  }
}

class LogInWithEmailAndPasswordFailure extends Failure {
  const LogInWithEmailAndPasswordFailure({required super.message});

  LogInWithEmailAndPasswordFailure.fromException(
    LogInWithEmailAndPasswordException exception,
  ) : this(message: exception.message);

  factory LogInWithEmailAndPasswordFailure.fromCode(String code) {
    final exception = LogInWithEmailAndPasswordException.fromCode(code);

    return LogInWithEmailAndPasswordFailure.fromException(exception);
  }
}
