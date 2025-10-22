import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:photo_paint/core/utils/validators.dart';
import 'package:photo_paint/features/auth/domain/entities/user.dart';
import 'package:photo_paint/features/auth/domain/repositories/auth_repository.dart';
import 'package:photo_paint/features/auth/domain/usecases/check_auth.dart';
import 'package:photo_paint/features/auth/domain/usecases/sign_in.dart';
import 'package:photo_paint/features/auth/domain/usecases/sign_out.dart';
import 'package:photo_paint/features/auth/domain/usecases/sign_up.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;
  final SignIn signIn;
  final CheckAuthStatus checkAuthStatus;
  final SignOut signOut;
  final SignUp signUp;

  AuthBloc({
    required this.authRepository,
    required this.signIn,
    required this.checkAuthStatus,
    required this.signOut,
    required this.signUp,
  }) : super(AuthInitial()) {
    on<AuthCheckRequested>(_onCheckAuth);
    on<SignInEmailPasswordRequested>(_onSignIn);
    on<SignUpEmailPasswordRequested>(_onSignUp);
    on<SignOutRequested>(_onSignOut);
  }

  Future<void> _onCheckAuth(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthChecking());

    final result = await checkAuthStatus();

    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (user) => user != null
          ? emit(Authenticated(user: user))
          : emit(Unauthenticated()),
    );
  }

  Future<void> _onSignIn(
    SignInEmailPasswordRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final emailError = Validators.validateEmail(event.email);
    final passwordError = Validators.validatePassword(event.password);

    final errors = [
      emailError,
      passwordError,
    ].where((error) => error != null).toList();

    if (errors.isNotEmpty) {
      emit(AuthError(message: errors.first!));
      return;
    }

    final result = await signIn(
      SignInParams(email: event.email, password: event.password),
    );

    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (user) => emit(Authenticated(user: user)),
    );
  }

  Future<void> _onSignOut(
    SignOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    final result = await signOut();

    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (_) => emit(Unauthenticated()),
    );
  }

  Future<void> _onSignUp(
    SignUpEmailPasswordRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final nameError = Validators.validateName(event.name);
    final emailError = Validators.validateEmail(event.email);
    final passwordError = Validators.validatePassword(event.password);
    final confirmPassError = Validators.validateConfirmPassword(
      event.password,
      event.confirmPassword,
    );

    final errors = [
      nameError,
      emailError,
      passwordError,
      confirmPassError,
    ].where((error) => error != null).toList();

    if (errors.isNotEmpty) {
      emit(AuthError(message: errors.first!));
      return;
    }

    final result = await signUp(
      SignUpParams(
        name: event.name,
        email: event.email,
        password: event.password,
      ),
    );

    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (user) => emit(Authenticated(user: user)),
    );
  }
}
