import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:photo_paint/core/errors/exceptions.dart' hide FirebaseException;
import 'package:photo_paint/core/errors/failure.dart';
import 'package:photo_paint/core/network/network_info.dart';
import 'package:photo_paint/core/utils/typedef.dart';
import 'package:photo_paint/features/auth/data/datasource/auth_remote_datasource.dart';
import 'package:photo_paint/features/auth/data/datasource/user_remote_datasource.dart';
import 'package:photo_paint/features/auth/domain/entities/user.dart';
import 'package:photo_paint/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(
    this.authRemoteDataSource,
    this.networkInfo,
    this.userRemoteDataSource,
  );

  final AuthRemoteDataSource authRemoteDataSource;
  final UserRemoteDataSource userRemoteDataSource;
  final NetworkInfo networkInfo;

  @override
  ResultFuture<UserEntity> signIn({
    required String email,
    required String password,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final user = await authRemoteDataSource.signIn(
          email: email,
          password: password,
        );

        return Right(user);
      } on FirebaseException catch (e) {
        return Left(LogInWithEmailAndPasswordFailure.fromCode(e.code));
      }
    } else {
      return const Left(NoInternetFailure());
    }
  }

  @override
  ResultFuture<UserEntity?> checkAuthStatus() async {
    if (await networkInfo.isConnected) {
      try {
        final user = await authRemoteDataSource.checkAuthStatus();

        if (user != null) return Right(user);

        return Right(null);
      } on FirebaseException catch (e) {
        return Left(LogInWithEmailAndPasswordFailure.fromCode(e.code));
      }
    } else {
      return const Left(NoInternetFailure());
    }
  }

  @override
  ResultVoid signOut() async {
    if (await networkInfo.isConnected) {
      try {
        await authRemoteDataSource.signOut();
      } on FirebaseException catch (_) {
        return Left(FirebaseFailure());
      }
      return const Right(null);
    } else {
      return const Left(NoInternetFailure());
    }
  }

  @override
  ResultFuture<UserEntity> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final user = await authRemoteDataSource.signUp(
          name: name,
          email: email,
          password: password,
        );

        await userRemoteDataSource.saveUserData(
          userId: user.uid,
          email: email,
          name: name,
        );

        return Right(user);
      } on SignUpWithEmailAndPasswordException catch (e) {
        return Left(SignUpWithEmailAndPasswordFailure.fromException(e));
      } on FirebaseDatabaseException catch (e) {
        return Left(FirebaseDatabaseFailure.fromException(e));
      }
    } else {
      return const Left(NoInternetFailure());
    }
  }
}
