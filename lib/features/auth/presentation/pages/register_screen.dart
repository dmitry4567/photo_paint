import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:photo_paint/core/widgets/snackbar.dart';
import 'package:photo_paint/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:photo_paint/features/auth/presentation/widgets/auth_button.dart';
import 'package:photo_paint/features/auth/presentation/widgets/auth_field.dart';
import 'package:photo_paint/features/auth/presentation/widgets/auth_title.dart';
import 'package:photo_paint/features/gallery/presentation/pages/gallery_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late TextEditingController _confirmPasswordController;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    super.dispose();

    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
  }

  bool get _isFormValid {
    return _nameController.text.isNotEmpty &&
        _emailController.text.isNotEmpty &&
        _passwordController.text.isNotEmpty &&
        _confirmPasswordController.text.isNotEmpty;
  }

  void _updateState() => setState(() {});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is Authenticated) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => GalleryScreen()),
          );
        } else if (state is AuthError) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(errorSnackBar(state.message));
        }
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: Stack(
          fit: StackFit.expand,
          children: [
            Positioned.fill(
              child: Image.asset("assets/images/bg.png", fit: BoxFit.cover),
            ),

            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    padding: EdgeInsets.only(
                      bottom: MediaQuery.of(context).viewInsets.bottom + 16,
                    ),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: IntrinsicHeight(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Expanded(
                              child: Center(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      AuthTitle(text: "Регистрация"),
                                      const SizedBox(height: 20),
                                      AuthField(
                                        title: "Имя",
                                        hintText: "Введите ваше имя",
                                        controller: _nameController,
                                        keyboardType: TextInputType.name,
                                        textInputAction: TextInputAction.next,
                                        onChanged: _updateState,
                                      ),
                                      const SizedBox(height: 20),
                                      AuthField(
                                        title: "e-mail",
                                        hintText: "Ваша электронная почта",
                                        controller: _emailController,
                                        keyboardType:
                                            TextInputType.emailAddress,
                                        textInputAction: TextInputAction.next,
                                        onChanged: _updateState,
                                      ),
                                      const SizedBox(height: 20),
                                      const Divider(
                                        height: 0.5,
                                        color: Color(0xff404040),
                                      ),
                                      const SizedBox(height: 20),
                                      AuthField(
                                        title: "Пароль",
                                        hintText: "8–16 символов",
                                        obscureText: true,
                                        controller: _passwordController,
                                        keyboardType:
                                            TextInputType.visiblePassword,
                                        textInputAction: TextInputAction.next,
                                        onChanged: _updateState,
                                      ),
                                      const SizedBox(height: 20),
                                      AuthField(
                                        title: "Подтверждение пароля",
                                        hintText: "8–16 символов",
                                        obscureText: true,
                                        controller: _confirmPasswordController,
                                        keyboardType:
                                            TextInputType.visiblePassword,
                                        textInputAction: TextInputAction.done,
                                        onChanged: _updateState,
                                      ),
                                      const SizedBox(height: 20),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  _isFormValid
                                      ? AuthButton(
                                          text: "Зарегистрироваться",
                                          onTap: () {
                                            context.read<AuthBloc>().add(
                                              SignUpEmailPasswordRequested(
                                                name: _nameController.text
                                                    .trim(),
                                                email: _emailController.text
                                                    .trim(),
                                                password: _passwordController
                                                    .text
                                                    .trim(),
                                                confirmPassword:
                                                    _confirmPasswordController
                                                        .text
                                                        .trim(),
                                              ),
                                            );
                                          },
                                          decoration: BoxDecoration(
                                            gradient: const LinearGradient(
                                              colors: [
                                                Color(0xFF8924E7),
                                                Color(0xFF6A46F9),
                                              ],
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
                                        )
                                      : AuthButton(
                                          text: "Зарегистрироваться",
                                          onTap: () {},
                                          decoration: const BoxDecoration(
                                            color: Colors.white,
                                          ),
                                          textStyle: GoogleFonts.roboto(
                                            fontSize: 17,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black,
                                          ),
                                          enabled: false,
                                        ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
