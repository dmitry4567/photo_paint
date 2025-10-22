import 'package:photo_paint/core/usecases/usecase.dart';
import 'package:photo_paint/core/utils/typedef.dart';
import 'package:photo_paint/features/gallery/domain/entities/image.dart';
import 'package:photo_paint/features/gallery/domain/repositories/gallery_repository.dart';

class GetListImages implements UseCaseWithoutParams<List<ImageEntity>> {
  const GetListImages(this._repository);

  final GalleryRepository _repository;

  @override
  ResultFuture<List<ImageEntity>> call() async => _repository.getListImages();
}
