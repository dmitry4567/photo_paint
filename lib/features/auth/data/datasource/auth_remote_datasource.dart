import 'package:firebase_auth/firebase_auth.dart';
import 'package:photo_paint/core/errors/exceptions.dart' hide FirebaseException;
import 'package:photo_paint/features/auth/domain/entities/user.dart';

abstract class AuthRemoteDataSource {
  Future<UserEntity> signIn({required String email, required String password});
  Future<UserEntity?> checkAuthStatus();
  Future<void> signOut();
  Future<UserEntity> signUp({
    required String name,
    required String email,
    required String password,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth firebaseAuth;

  AuthRemoteDataSourceImpl({required this.firebaseAuth});

  @override
  Future<UserEntity> signIn({
    required String email,
    required String password,
  }) async {
    final result = await firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = result.user!;

    return UserEntity(uid: user.uid, email: user.email ?? '');
  }

  @override
  Future<UserEntity?> checkAuthStatus() async {
    final user = firebaseAuth.currentUser;

    if (user != null) {
      return UserEntity(uid: user.uid, email: user.email ?? '');
    }

    return null;
  }

  @override
  Future<void> signOut() async {
    return await firebaseAuth.signOut();
  }

  @override
  Future<UserEntity> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final result = await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = result.user!;

      return UserEntity(uid: user.uid, email: user.email!);
    } on FirebaseException catch (e) {
      throw SignUpWithEmailAndPasswordException.fromCode(e.code);
    }
  }
}
