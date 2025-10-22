import 'package:dartz/dartz.dart';
import 'package:photo_paint/core/errors/exceptions.dart';
import 'package:photo_paint/core/errors/failure.dart';
import 'package:photo_paint/core/network/network_info.dart';
import 'package:photo_paint/core/utils/typedef.dart';
import 'package:photo_paint/features/gallery/data/datasource/gallery_remote_datasource.dart';
import 'package:photo_paint/features/gallery/domain/entities/image.dart';
import 'package:photo_paint/features/gallery/domain/repositories/gallery_repository.dart';

class GalleryRepositoryImpl implements GalleryRepository {
  const GalleryRepositoryImpl(this._remoteDataSource, this.networkInfo);

  final GalleryRemoteDataSource _remoteDataSource;
  final NetworkInfo networkInfo;

  @override
  ResultFuture<List<ImageEntity>> getListImages() async {
    if (await networkInfo.isConnected) {
      try {
        final images = await _remoteDataSource.getListImages();

        return Right(images);
      } on APIException catch (e) {
        return Left(ApiFailure.fromException(e));
      }
    } else {
      return const Left(NoInternetFailure());
    }
  }
}
