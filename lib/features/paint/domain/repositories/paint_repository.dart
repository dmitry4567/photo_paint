import 'dart:typed_data';
import 'package:photo_paint/core/utils/typedef.dart';

abstract class PaintRepository {
  const PaintRepository();

  ResultVoid saveImage({required Uint8List imageData});
  ResultVoid updateImage({required Uint8List imageData, required String imageId});
}
