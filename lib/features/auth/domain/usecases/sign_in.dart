import 'package:equatable/equatable.dart';
import 'package:photo_paint/core/usecases/usecase.dart';
import 'package:photo_paint/core/utils/typedef.dart';
import 'package:photo_paint/features/auth/domain/entities/user.dart';
import 'package:photo_paint/features/auth/domain/repositories/auth_repository.dart';

class SignIn implements UseCaseWithParams<UserEntity, SignInParams> {
  const SignIn(this._repository);

  final AuthRepository _repository;

  @override
  ResultFuture<UserEntity> call(SignInParams params) async =>
      _repository.signIn(email: params.email, password: params.password);
}

class SignInParams extends Equatable {
  final String email;
  final String password;

  const SignInParams({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}
