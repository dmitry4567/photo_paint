import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:photo_paint/core/api/api_client.dart';
import 'package:photo_paint/core/errors/exceptions.dart';
import 'package:photo_paint/features/gallery/data/model/image_model.dart';

abstract class GalleryRemoteDataSource {
  Future<List<ImageModel>> getListImages();
}

class GalleryRemoteDataSourceImpl implements GalleryRemoteDataSource {
  final FirebaseAuth firebaseAuth;
  final ApiClient apiClient;

  GalleryRemoteDataSourceImpl({
    required this.firebaseAuth,
    required this.apiClient,
  });

  @override
  Future<List<ImageModel>> getListImages() async {
    try {
      final user = firebaseAuth.currentUser;

      final response = await apiClient.get(
        '/user_images.json?orderBy="userId"&equalTo="${user!.uid}"',
        options: Options(),
      );

      if (response.data == null) return [];

      final data = response.data as Map<dynamic, dynamic>?;

      return data!.entries
          .map((entry) => ImageModel.fromMapEntry(entry))
          .toList();
    } on APIException catch (e) {
      throw APIException(message: e.message, statusCode: e.statusCode);
    } on DioException catch (e) {
      throw convertDioErrorToFailure(e);
    }
  }
}
