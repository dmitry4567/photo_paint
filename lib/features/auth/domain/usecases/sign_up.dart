import 'package:equatable/equatable.dart';
import 'package:photo_paint/core/usecases/usecase.dart';
import 'package:photo_paint/core/utils/typedef.dart';
import 'package:photo_paint/features/auth/domain/entities/user.dart';
import 'package:photo_paint/features/auth/domain/repositories/auth_repository.dart';

class SignUp implements UseCaseWithParams<UserEntity, SignUpParams> {
  const SignUp(this._repository);

  final AuthRepository _repository;

  @override
  ResultFuture<UserEntity> call(SignUpParams params) async =>
      _repository.signUp(
        name: params.name,
        email: params.email,
        password: params.password,
      );
}

class SignUpParams extends Equatable {
  final String name;
  final String email;
  final String password;

  const SignUpParams({
    required this.name,
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [name, email, password];
}
