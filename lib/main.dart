import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart' hide BoxShadow;
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:photo_paint/core/theme/theme.dart';
import 'package:photo_paint/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:photo_paint/features/auth/presentation/pages/sign_in_screen.dart';
import 'package:photo_paint/features/gallery/presentation/bloc/gallery_bloc.dart';
import 'package:photo_paint/features/gallery/presentation/pages/gallery_screen.dart';
import 'package:photo_paint/features/paint/presentation/bloc/paint_bloc.dart';
import 'package:photo_paint/firebase_options.dart';
import 'package:photo_paint/injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await di.init();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => di.sl<AuthBloc>()..add(AuthCheckRequested()),
        ),
        BlocProvider(create: (context) => di.sl<GalleryBloc>()),
        BlocProvider(create: (context) => di.sl<PaintBloc>()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      title: "Photo Paint",
      home: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/bg.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: MyHomePage(),
        ),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is Authenticated) {
          return GalleryScreen();
        } else if (state is Unauthenticated ||
            state is AuthError ||
            state is AuthLoading) {
          return SignInScreen();
        } else if (state is AuthChecking) {
          return const Scaffold(body: LoadingWidget());
        }
        return const Center(child: Text("No data"));
      },
    );
  }
}

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset("assets/images/bg.png", fit: BoxFit.cover),
        ),
        Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
          ),
        ),
      ],
    );
  }
}
