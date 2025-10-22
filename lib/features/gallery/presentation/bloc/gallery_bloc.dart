import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:photo_paint/features/gallery/domain/entities/image.dart';
import 'package:photo_paint/features/gallery/domain/usecases/get_list_images.dart';

part 'gallery_event.dart';
part 'gallery_state.dart';

class GalleryBloc extends Bloc<GalleryEvent, GalleryState> {
  final GetListImages getListImages;

  GalleryBloc({required this.getListImages}) : super(GalleryInitial()) {
    on<LoadGallery>((event, emit) async {
      emit(GalleryLoading());

      final result = await getListImages();

      result.fold(
        (failure) => emit(GalleryError(message: failure.message)),
        (images) => emit(GalleryLoaded(images: images)),
      );
    });
  }
}
