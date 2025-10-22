import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_painter_v2/flutter_painter.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ios_color_picker/show_ios_color_picker.dart';
import 'package:photo_paint/core/widgets/appbar.dart';
import 'package:photo_paint/core/widgets/snackbar.dart';
import 'package:photo_paint/features/gallery/presentation/bloc/gallery_bloc.dart';
import 'package:photo_paint/features/paint/presentation/bloc/paint_bloc.dart';
import 'package:photo_paint/core/theme/my_icons.dart';
import 'package:photo_paint/features/paint/presentation/bloc/paint_event.dart';
import 'package:photo_paint/features/paint/presentation/bloc/paint_state.dart';
import 'package:photo_paint/features/paint/presentation/widgets/icon_button_widget.dart';
import 'package:photo_paint/features/paint/presentation/widgets/stroke_width_overlay.dart';
import 'package:screenshot/screenshot.dart';

class PaintScreen extends StatefulWidget {
  const PaintScreen({super.key, required this.title});

  final String title;

  @override
  State<PaintScreen> createState() => _PaintScreenState();
}

class _PaintScreenState extends State<PaintScreen> {
  PainterController controller = PainterController();
  IOSColorPickerController iosColorPickerController =
      IOSColorPickerController();

  Color _selectedColor = Colors.black;
  double _strokeWidth = 4.0;
  bool _isPainting = true;
  bool _isEraser = false;

  OverlayEntry? _strokeWidthOverlay;

  final ImagePicker picker = ImagePicker();
  ScreenshotController screenshotController = ScreenshotController();

  @override
  void initState() {
    super.initState();

    _initializeController();
  }

  void _initializeController() {
    controller = PainterController(
      settings: PainterSettings(
        freeStyle: FreeStyleSettings(
          mode: FreeStyleMode.draw,
          color: _selectedColor,
          strokeWidth: _strokeWidth,
        ),
      ),
    );
  }

  void _setDrawingMode() {
    setState(() {
      _isEraser = false;
      _isPainting = true;
      controller.freeStyleMode = FreeStyleMode.draw;
      controller.freeStyleColor = _selectedColor;
      controller.freeStyleStrokeWidth = _strokeWidth;
    });
  }

  void _drawingMode() {
    _setDrawingMode();

    if (_isPainting) {
      _showStrokeWidthPicker();
    }
  }

  void _setEraserMode() {
    setState(() {
      _isEraser = true;
      _isPainting = false;
      controller.freeStyleMode = FreeStyleMode.erase;
      controller.freeStyleStrokeWidth = _strokeWidth * 2;
    });
  }

  void _changeStrokeWidth(double width) {
    setState(() {
      _strokeWidth = width;
      controller.freeStyleStrokeWidth = _isEraser ? width * 2 : width;
    });
    _updateStrokeWidthOverlay();
  }

  void _showStrokeWidthPicker() {
    if (_strokeWidthOverlay != null) return;

    final overlay = Overlay.of(context);

    _strokeWidthOverlay = OverlayEntry(
      builder: (context) => StrokeWidthOverlayContent(
        strokeWidth: _strokeWidth,
        onStrokeWidthChanged: _changeStrokeWidth,
        onClose: _closeStrokeWidthPicker,
      ),
    );

    overlay.insert(_strokeWidthOverlay!);
  }

  void _updateStrokeWidthOverlay() {
    if (_strokeWidthOverlay != null) {
      _strokeWidthOverlay!.markNeedsBuild();
    }
  }

  void _closeStrokeWidthPicker() {
    _strokeWidthOverlay?.remove();
    _strokeWidthOverlay = null;
  }

  @override
  void dispose() {
    _strokeWidthOverlay?.remove();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: BlocBuilder<PaintBloc, PaintState>(
          builder: (context, state) {
            return customAppBar(
              title: widget.title,
              leading: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(MyIcons.back, color: Colors.white, size: 20),
              ),
              actions: [
                Container(
                  padding: const EdgeInsets.only(right: 8),
                  child: BlocBuilder<PaintBloc, PaintState>(
                    builder: (context, state) {
                      if (state.isSaving) {
                        return Container(
                          margin: EdgeInsets.only(right: 10),
                          width: 25,
                          height: 25,
                          child: CircularProgressIndicator(color: Colors.white),
                        );
                      }
                      return IconButton(
                        onPressed: () async {
                          try {
                            final Uint8List? image = await screenshotController
                                .capture();
                            if (image == null) return;

                            if (!context.mounted) return;

                            context.read<PaintBloc>().add(
                              SaveDrawingPressed(imageData: image),
                            );
                          } catch (error) {
                            if (!mounted) return;

                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                errorSnackBar('Ошибка при сохранении'),
                              );
                          }
                        },
                        icon: const Icon(
                          MyIcons.ok,
                          color: Colors.white,
                          size: 18,
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
      body: BlocConsumer<PaintBloc, PaintState>(
        listener: (context, state) {
          if (state.saveSuccess) {
            Navigator.of(context).pop();
            context.read<GalleryBloc>().add(LoadGallery());
          }
          if (state.error != null) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(errorSnackBar(state.error!));
          }
        },
        builder: (context, state) {
          if (state.isEditing &&
              state.imageData != null &&
              state.backgroundImage == null) {
            context.read<PaintBloc>().add(
              LoadBackgroundEvent(state.imageData!),
            );
          }

          if (state.isLoadingBackground) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.white),
            );
          }

          if (state.backgroundImage != null) {
            controller.background = state.backgroundImage!.backgroundDrawable;
          }

          return Stack(
            children: [
              Positioned.fill(
                child: Image.asset("assets/images/bg.png", fit: BoxFit.cover),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      right: 12,
                      top: 24,
                      bottom: 24,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconButtonWidget(
                          onPressed: () async {
                            try {
                              final Uint8List? image =
                                  await screenshotController.capture();
                              if (image == null) return;

                              if (!context.mounted) return;

                              context.read<PaintBloc>().add(
                                ShareDrawingPressed(image),
                              );
                            } catch (error) {
                              if (!mounted) return;

                              ScaffoldMessenger.of(context)
                                ..hideCurrentSnackBar()
                                ..showSnackBar(
                                  errorSnackBar(
                                    'Не удалось поделиться изображением',
                                  ),
                                );
                            }
                          },
                          icon: MyIcons.load,
                          iconSize: 18,
                          isActive: false,
                        ),
                        IconButtonWidget(
                          icon: MyIcons.image,
                          iconSize: 20,
                          onPressed: () async {
                            final XFile? pickedFile = await picker.pickImage(
                              source: ImageSource.gallery,
                            );
                            if (pickedFile != null) {
                              final croppedFile = await ImageCropper()
                                  .cropImage(
                                    sourcePath: pickedFile.path,
                                    aspectRatio: CropAspectRatio(
                                      ratioX: 333,
                                      ratioY: 508,
                                    ),
                                    compressQuality: 100,
                                    compressFormat: ImageCompressFormat.png,
                                    uiSettings: [
                                      IOSUiSettings(
                                        title: 'Обрезка',
                                        aspectRatioLockEnabled: true,
                                      ),
                                    ],
                                  );

                              if (croppedFile != null) {
                                if (!context.mounted) return;

                                context.read<PaintBloc>().add(
                                  UpdateBackgroundFromFile(
                                    XFile(croppedFile.path),
                                  ),
                                );
                              }
                            }
                          },
                        ),
                        IconButtonWidget(
                          onPressed: _drawingMode,
                          icon: MyIcons.draw,
                          iconSize: 18,
                          isActive: _isPainting,
                        ),
                        IconButtonWidget(
                          onPressed: _setEraserMode,
                          icon: MyIcons.erase,
                          iconSize: 22,
                          isActive: _isEraser,
                        ),
                        IconButtonWidget(
                          onPressed: () {
                            iosColorPickerController.showNativeIosColorPicker(
                              startingColor: _selectedColor,
                              darkMode: true,
                              onColorChanged: (color) {
                                setState(() {
                                  _selectedColor = color;
                                  controller.freeStyleColor = _selectedColor;
                                });
                              },
                            );
                          },
                          icon: MyIcons.palete,
                          iconSize: 24,
                          isActive: false,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(left: 24, right: 24),
                    width: 333,
                    height: 508,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Screenshot(
                        controller: screenshotController,
                        child: Container(
                          color: Colors.white,
                          child: FlutterPainter(controller: controller),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
