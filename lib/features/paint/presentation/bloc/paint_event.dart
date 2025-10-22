import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:share_plus/share_plus.dart';

abstract class PaintEvent extends Equatable {
  const PaintEvent();

  @override
  List<Object?> get props => [];
}

class CreateNewDrawing extends PaintEvent {}

class EditExistingDrawing extends PaintEvent {
  final String imageData;
  final String imageId;

  const EditExistingDrawing(this.imageData, this.imageId);
}

class LoadBackgroundEvent extends PaintEvent {
  final String imageData;
  const LoadBackgroundEvent(this.imageData);
}

class UpdateBackgroundFromFile extends PaintEvent {
  final XFile file;
  const UpdateBackgroundFromFile(this.file);
}

class SaveDrawingPressed extends PaintEvent {
  final Uint8List imageData;

  const SaveDrawingPressed({required this.imageData});
}

class DeleteImageEvent extends PaintEvent {
  final String filename;
  final String mime;
  final int imageId;

  const DeleteImageEvent({
    required this.filename,
    required this.mime,
    required this.imageId,
  });
}

class ShareDrawingPressed extends PaintEvent {
  final Uint8List imageData;

  const ShareDrawingPressed(this.imageData);
}
