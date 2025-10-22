import 'package:photo_paint/core/utils/typedef.dart';
import 'package:photo_paint/features/gallery/domain/entities/image.dart';

abstract class GalleryRepository {
  const GalleryRepository();

  ResultFuture<List<ImageEntity>> getListImages();
}
