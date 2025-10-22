import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:photo_paint/core/errors/exceptions.dart' hide FirebaseException;

abstract class UserRemoteDataSource {
  Future<void> saveUserData({
    required String userId,
    required String email,
    required String name,
  });
}

class UserRemoteDatasourceImpl implements UserRemoteDataSource {
  const UserRemoteDatasourceImpl({required this.firebaseDatabase});

  final FirebaseDatabase firebaseDatabase;

  @override
  Future<void> saveUserData({
    required String userId,
    required String email,
    required String name,
  }) async {
    try {
      await firebaseDatabase.ref().child('users/$userId').set({
        'name': name,
        'email': email,
        'createdAt': ServerValue.timestamp,
      });
    } on FirebaseException catch (e) {
      throw FirebaseDatabaseException.fromCode(e.code);
    }
  }
}
