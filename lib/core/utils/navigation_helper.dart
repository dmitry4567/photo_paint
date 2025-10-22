import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:photo_paint/features/gallery/domain/entities/image.dart';
import 'package:photo_paint/features/paint/presentation/bloc/paint_bloc.dart';
import 'package:photo_paint/features/paint/presentation/bloc/paint_event.dart';
import 'package:photo_paint/features/paint/presentation/pages/paint_screen.dart';

void openNewImageScreen(BuildContext context) {
  context.read<PaintBloc>().add(CreateNewDrawing());

  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => PaintScreen(title: 'Новое изображение')),
  );
}

void openEditImageScreen(BuildContext context, ImageEntity image) {
  context.read<PaintBloc>().add(EditExistingDrawing(image.imageData, image.id));
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => PaintScreen(title: 'Редактирование')),
  );
}
