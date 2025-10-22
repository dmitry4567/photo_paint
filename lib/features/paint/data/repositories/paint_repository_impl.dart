import 'dart:convert';
import 'dart:typed_data';
import 'package:dartz/dartz.dart';
import 'package:photo_paint/core/errors/exceptions.dart';
import 'package:photo_paint/core/errors/failure.dart';
import 'package:photo_paint/core/network/network_info.dart';
import 'package:photo_paint/core/utils/typedef.dart';
import 'package:photo_paint/features/paint/data/datasource/image_remote_datasource.dart';
import 'package:photo_paint/features/paint/data/datasource/noticifation_local_datasource.dart';
import 'package:photo_paint/features/paint/domain/repositories/paint_repository.dart';

class PaintRepositoryImpl implements PaintRepository {
  PaintRepositoryImpl(
    {required this.notificationLocalDataSource,
    required this.imageRemoteDatasource,
    required this.networkInfo,}
  );

  final NotificationLocalDataSource notificationLocalDataSource;
  final ImageRemoteDatasource imageRemoteDatasource;
  final NetworkInfo networkInfo;

  @override
  ResultVoid saveImage({required Uint8List imageData}) async {
    if (await networkInfo.isConnected) {
      try {
        final base64Image = base64Encode(imageData);

        await imageRemoteDatasource.saveImage(base64Image: base64Image);

        await notificationLocalDataSource.showNotification(
          title: "Сохранено",
          body: "Изображение успешно сохранено",
        );

        return Right(null);
      } on APIException catch (e) {
        return Left(ApiFailure.fromException(e));
      }
    } else {
      return const Left(NoInternetFailure());
    }
  }

  @override
  ResultVoid updateImage({
    required Uint8List imageData,
    required String imageId,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final base64Image = base64Encode(imageData);

        await imageRemoteDatasource.updateImage(
          base64Image: base64Image,
          imageId: imageId,
        );

        await notificationLocalDataSource.showNotification(
          title: "Сохранено",
          body: "Изображение успешно сохранено",
        );

        return Right(null);
      } on FirebaseDatabaseException catch (e) {
        return Left(FirebaseDatabaseFailure.fromException(e));
      }
    } else {
      return const Left(NoInternetFailure());
    }
  }
}
