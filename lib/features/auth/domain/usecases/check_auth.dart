import 'package:photo_paint/core/usecases/usecase.dart';
import 'package:photo_paint/core/utils/typedef.dart';
import 'package:photo_paint/features/auth/domain/entities/user.dart';
import 'package:photo_paint/features/auth/domain/repositories/auth_repository.dart';

class CheckAuthStatus implements UseCaseWithoutParams<UserEntity?> {
  const CheckAuthStatus(this._repository);

  final AuthRepository _repository;

  @override
  ResultFuture<UserEntity?> call() async => _repository.checkAuthStatus();
}
