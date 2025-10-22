import 'package:flutter/material.dart' hide BoxShadow;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:photo_paint/core/widgets/appbar.dart';
import 'package:photo_paint/core/widgets/snackbar.dart';
import 'package:photo_paint/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:photo_paint/features/auth/presentation/widgets/auth_button.dart';
import 'package:photo_paint/features/gallery/presentation/bloc/gallery_bloc.dart';
import 'package:photo_paint/features/gallery/presentation/widgets/image_widget.dart';
import 'package:photo_paint/core/theme/my_icons.dart';
import 'package:photo_paint/core/utils/navigation_helper.dart';

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  @override
  void initState() {
    super.initState();

    context.read<GalleryBloc>().add(LoadGallery());
  }

  void _showLogoutConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.logout, color: Color(0xffE94647), size: 48),
                SizedBox(height: 16),
                Text(
                  'Выход из аккаунта',
                  style: GoogleFonts.roboto(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Вы уверены, что хотите выйти?',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.roboto(color: Colors.grey[600]),
                ),
                SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.white,
                        ),
                        child: Text(
                          'Отмена',
                          style: GoogleFonts.roboto(color: Colors.black),
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                          context.read<AuthBloc>().add(SignOutRequested());
                        },
                        child: Text(
                          'Выйти',
                          style: GoogleFonts.roboto(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,
      appBar: customAppBar(
        title: "Галерея",
        leading: IconButton(
          onPressed: () {
            _showLogoutConfirmationDialog(context);
          },
          icon: Icon(MyIcons.signOut, color: Color(0xffE94647), size: 24),
        ),
        actions: [
          BlocBuilder<GalleryBloc, GalleryState>(
            builder: (context, state) {
              if (state is GalleryLoaded) {
                return state.images.isNotEmpty
                    ? IconButton(
                        onPressed: () {
                          openNewImageScreen(context);
                        },
                        icon: Icon(
                          MyIcons.newImage,
                          color: Colors.white,
                          size: 24,
                        ),
                      )
                    : SizedBox();
              }
              return SizedBox();
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset("assets/images/bg.png", fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 46, left: 24, right: 24),
            child: BlocConsumer<GalleryBloc, GalleryState>(
              listener: (context, state) {
                if (state is GalleryError) {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(errorSnackBar(state.message));
                }
              },
              builder: (context, state) {
                return RefreshIndicator(
                  onRefresh: () async {
                    context.read<GalleryBloc>().add(LoadGallery());
                  },
                  child: SafeArea(
                    child: CustomScrollView(
                      physics: AlwaysScrollableScrollPhysics(),
                      slivers: [_buildSliverContent(state, context)],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

Widget _buildSliverContent(GalleryState state, BuildContext context) {
  if (state is GalleryLoading) {
    return SliverFillRemaining(
      child: Center(child: CircularProgressIndicator(color: Colors.white)),
    );
  } else if (state is GalleryLoaded) {
    if (state.images.isNotEmpty) {
      return SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 15.0,
          mainAxisSpacing: 16.0,
          childAspectRatio: 1.0,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) => ImageWidget(image: state.images[index]),
          childCount: state.images.length,
        ),
      );
    } else {
      return SliverFillRemaining(
        child: SafeArea(
          child: Stack(
            children: [
              Positioned(
                bottom: 30,
                left: 0,
                right: 0,
                child: AuthButton(
                  text: "Создать",
                  onTap: () {
                    openNewImageScreen(context);
                  },
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF8924E7), Color(0xFF6A46F9)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  textStyle: GoogleFonts.roboto(
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                  enabled: true,
                ),
              ),
            ],
          ),
        ),
      );
    }
  }
  return SliverToBoxAdapter(child: SizedBox());
}
