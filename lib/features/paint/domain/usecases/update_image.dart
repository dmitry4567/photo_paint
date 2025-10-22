import 'dart:typed_data';
import 'package:equatable/equatable.dart';
import 'package:photo_paint/core/usecases/usecase.dart';
import 'package:photo_paint/core/utils/typedef.dart';
import 'package:photo_paint/features/paint/domain/repositories/paint_repository.dart';

class UpdateImage implements UseCaseWithParams<void, UpdateImageParams> {
  const UpdateImage(this._repository);

  final PaintRepository _repository;

  @override
  ResultVoid call(UpdateImageParams params) async => _repository.updateImage(
    imageData: params.imageData,
    imageId: params.imageId,
  );
}

class UpdateImageParams extends Equatable {
  final Uint8List imageData;
  final String imageId;

  const UpdateImageParams({required this.imageData, required this.imageId});

  @override
  List<Object?> get props => [imageData, imageId];
}
