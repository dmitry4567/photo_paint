import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:bloc/bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:photo_paint/features/paint/domain/usecases/save_image.dart';
import 'package:photo_paint/features/paint/domain/usecases/update_image.dart';
import 'package:photo_paint/features/paint/presentation/bloc/paint_event.dart';
import 'package:photo_paint/features/paint/presentation/bloc/paint_state.dart';
import 'package:share_plus/share_plus.dart';

class PaintBloc extends Bloc<PaintEvent, PaintState> {
  final SaveImage saveImage;
  final UpdateImage updateImage;

  PaintBloc({required this.saveImage, required this.updateImage})
    : super(const PaintState()) {
    on<CreateNewDrawing>((event, emit) {
      emit(const PaintState(isEditing: false));
    });

    on<EditExistingDrawing>((event, emit) {
      emit(
        PaintState(
          isEditing: true,
          imageData: event.imageData,
          imageId: event.imageId,
        ),
      );
    });

    on<LoadBackgroundEvent>((event, emit) async {
      emit(state.copyWith(isLoadingBackground: true));

      try {
        final uint8list = base64.decode(event.imageData);
        final codec = await ui.instantiateImageCodec(uint8list);
        final frame = await codec.getNextFrame();

        emit(
          state.copyWith(isLoadingBackground: false, backgroundImage: frame.image),
        );
      } catch (e) {
        emit(
          state.copyWith(
            isLoadingBackground: false,
            error: 'Ошибка загрузки фона',
          ),
        );
      }
    });

    on<UpdateBackgroundFromFile>((event, emit) async {
      emit(state.copyWith(isLoadingBackground: true));

      try {
        final Uint8List bytes = await event.file.readAsBytes();
        final ui.Codec codec = await ui.instantiateImageCodec(bytes);
        final ui.FrameInfo frame = await codec.getNextFrame();

        emit(
          state.copyWith(
            isLoadingBackground: false,
            backgroundImage: frame.image,
          ),
        );
      } catch (e) {
        emit(
          state.copyWith(
            isLoadingBackground: false,
            error: 'Ошибка загрузки изображения',
          ),
        );
      }
    });

    on<SaveDrawingPressed>((event, emit) async {
      emit(state.copyWith(isSaving: true));

      if (!state.isEditing) {
        final result = await saveImage(
          SaveImageParams(imageData: event.imageData),
        );

        result.fold(
          (failure) =>
              emit(state.copyWith(error: failure.message, isSaving: false)),
          (_) => emit(state.copyWith(saveSuccess: true)),
        );
      } else if (state.isEditing) {
        final result = await updateImage(UpdateImageParams(imageData: event.imageData, imageId: state.imageId!));

        result.fold(
          (failure) =>
              emit(state.copyWith(error: failure.message, isSaving: false)),
          (_) => emit(state.copyWith(saveSuccess: true)),
        );
      }
    });

    on<ShareDrawingPressed>((event, emit) async {
      try {
        final tempDir = await getTemporaryDirectory();
        final file = await File('${tempDir.path}/screenshot.png').create();
        await file.writeAsBytes(event.imageData);

        await SharePlus.instance.share(ShareParams(files: [XFile(file.path)]));
      } catch (e) {
        emit(state.copyWith(error: e.toString()));
      }
    });
  }
}
