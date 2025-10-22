import 'package:photo_paint/core/utils/typedef.dart';
import 'package:photo_paint/features/auth/domain/entities/user.dart';

abstract class AuthRepository {
  const AuthRepository();

  ResultFuture<UserEntity> signIn({
    required String email,
    required String password,
  });
  ResultFuture<UserEntity?> checkAuthStatus();
  ResultVoid signOut();
  ResultFuture<UserEntity> signUp({
    required String name,
    required String email,
    required String password,
  });
}
