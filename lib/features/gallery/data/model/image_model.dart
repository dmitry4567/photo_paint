import 'package:photo_paint/features/gallery/domain/entities/image.dart';

class ImageModel extends ImageEntity {
  const ImageModel({
    required super.id,
    required super.imageData,
    required super.name,
    required super.uploadedAt,
  });

  const ImageModel.placeholder()
    : this(id: "", imageData: "", name: "", uploadedAt: 0);

  ImageModel copyWith({
    String? id,
    String? imageData,
    String? name,
    int? uploadedAt,
  }) {
    return ImageModel(
      id: id ?? this.id,
      imageData: imageData ?? this.imageData,
      name: name ?? this.name,
      uploadedAt: uploadedAt ?? this.uploadedAt,
    );
  }

  factory ImageModel.fromJson(Map<String, dynamic> json) {
    return ImageModel(
      id: json['id'] as String,
      imageData: json['imageData'] as String,
      name: json['name'] as String,
      uploadedAt: json['uploadedAt'] as int,
    );
  }

  factory ImageModel.fromMapEntry(MapEntry<dynamic, dynamic> entry) {
    return ImageModel(
      id: entry.key,
      imageData: entry.value['imageData'],
      name: entry.value['name'],
      uploadedAt: entry.value['uploadedAt'],
    );
  }
}
