import 'dart:typed_data';
import 'package:equatable/equatable.dart';
import 'package:photo_paint/core/usecases/usecase.dart';
import 'package:photo_paint/core/utils/typedef.dart';
import 'package:photo_paint/features/paint/domain/repositories/paint_repository.dart';

class SaveImage implements UseCaseWithParams<void, SaveImageParams> {
  const SaveImage(this._repository);

  final PaintRepository _repository;

  @override
  ResultVoid call(SaveImageParams params) async =>
      _repository.saveImage(imageData: params.imageData);
}

class SaveImageParams extends Equatable {
  final Uint8List imageData;

  const SaveImageParams({required this.imageData});

  @override
  List<Object?> get props => [imageData];
}
