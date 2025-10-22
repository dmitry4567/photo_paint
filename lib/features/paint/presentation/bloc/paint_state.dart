import 'dart:ui' as ui;

import 'package:equatable/equatable.dart';

class PaintState extends Equatable {
  final bool isEditing;
  final String? imageId;
  final String? imageData;
  final bool isSaving;
  final bool isLoadingBackground;
  final ui.Image? backgroundImage;
  final bool saveSuccess;
  final String? error;

  const PaintState({
    this.isEditing = false,
    this.imageId,
    this.imageData,
    this.isSaving = false,
    this.isLoadingBackground = false,
    this.backgroundImage,
    this.saveSuccess = false,
    this.error,
  });

  PaintState copyWith({
    bool? isEditing,
    String? imageId,
    String? imageData,
    bool? isSaving,
    bool? isLoadingBackground,
    ui.Image? backgroundImage,
    bool? saveSuccess,
    String? error,
  }) {
    return PaintState(
      isEditing: isEditing ?? this.isEditing,
      imageId: imageId ?? this.imageId,
      imageData: imageData ?? this.imageData,
      isSaving: isSaving ?? this.isSaving,
      isLoadingBackground: isLoadingBackground ?? this.isLoadingBackground,
      backgroundImage: backgroundImage ?? this.backgroundImage,
      saveSuccess: saveSuccess ?? this.saveSuccess,
      error: error,
    );
  }

  @override
  List<Object?> get props => [
    isEditing,
    imageId,
    imageData,
    isSaving,
    isLoadingBackground,
    backgroundImage,
    saveSuccess,
    error,
  ];
}
