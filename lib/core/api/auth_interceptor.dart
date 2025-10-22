import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthInterceptor extends QueuedInterceptorsWrapper {
  final Dio dio;
  final FirebaseAuth firebaseAuth;

  AuthInterceptor({required this.dio, required this.firebaseAuth});

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await firebaseAuth.currentUser!.getIdToken();

    if (token != null) {
      options.queryParameters['auth'] = '$token';
    }

    return handler.next(options);
  }

  @override
  Future<void> onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) async {
    handler.next(response);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    return handler.resolve(err.response!);
  }
}
