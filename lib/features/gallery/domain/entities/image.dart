import 'package:equatable/equatable.dart';

class ImageEntity extends Equatable {
  final String id;
  final String imageData;
  final String name;
  final int uploadedAt;

  const ImageEntity({
    required this.id,
    required this.imageData,
    required this.name,
    required this.uploadedAt,
  });

  @override
  List<Object?> get props => [id, imageData, name, uploadedAt];
}
