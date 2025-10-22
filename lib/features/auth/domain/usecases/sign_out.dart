import 'package:photo_paint/core/usecases/usecase.dart';
import 'package:photo_paint/core/utils/typedef.dart';
import 'package:photo_paint/features/auth/domain/repositories/auth_repository.dart';

class SignOut implements UseCaseWithoutParams<void> {
  const SignOut(this._repository);

  final AuthRepository _repository;

  @override
  ResultVoid call() async => _repository.signOut();
}
