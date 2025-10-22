import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:photo_paint/core/api/api_client.dart';
import 'package:photo_paint/core/errors/exceptions.dart' hide FirebaseException;

abstract class ImageRemoteDatasource {
  Future<void> saveImage({required String base64Image});
  Future<void> updateImage({
    required String base64Image,
    required String imageId,
  });
}

class ImageRemoteDatasourceImpl implements ImageRemoteDatasource {
  const ImageRemoteDatasourceImpl({
    required this.firebaseDatabase,
    required this.apiClient,
  });

  final FirebaseDatabase firebaseDatabase;
  final ApiClient apiClient;

  @override
  Future<void> saveImage({required String base64Image}) async {
    try {
      final user = FirebaseAuth.instance.currentUser;

      final Map<String, dynamic> payload = {
        'userId': user!.uid,
        'imageData': base64Image,
        'name': 'test',
        'uploadedAt': DateTime.now().millisecondsSinceEpoch,
      };

      await apiClient.post(
        '/user_images.json',
        data: payload,
        options: Options(),
      );
    } on APIException catch (e) {
      throw APIException(message: e.message, statusCode: e.statusCode);
    } on DioException catch (e) {
      throw convertDioErrorToFailure(e);
    }
  }

  @override
  Future<void> updateImage({
    required String base64Image,
    required String imageId,
  }) async {
    try {
      await firebaseDatabase.ref().child('user_images/$imageId').update({
        'imageData': base64Image,
        'name': "test",
        'uploadedAt': ServerValue.timestamp,
      });
    } on FirebaseException catch (e) {
      throw FirebaseDatabaseException.fromCode(e.code);
    }
  }
}
