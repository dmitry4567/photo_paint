import 'package:dartz/dartz.dart';
import 'package:photo_paint/core/errors/failure.dart';

typedef ResultFuture<T> = Future<Either<Failure, T>>;
typedef ResultVoid = ResultFuture<void>;
typedef ResultBool = ResultFuture<bool>;

typedef DataMap = Map<String, dynamic>;