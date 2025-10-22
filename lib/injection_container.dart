import 'package:firebase_database/firebase_database.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get_it/get_it.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:photo_paint/core/api/api_client.dart';
import 'package:photo_paint/core/api/auth_interceptor.dart';
import 'package:photo_paint/core/constants/app_constants.dart';
import 'package:photo_paint/core/network/network_info.dart';
import 'package:photo_paint/features/auth/data/datasource/auth_remote_datasource.dart';
import 'package:photo_paint/features/auth/data/datasource/user_remote_datasource.dart';
import 'package:photo_paint/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:photo_paint/features/auth/domain/repositories/auth_repository.dart';
import 'package:photo_paint/features/auth/domain/usecases/check_auth.dart';
import 'package:photo_paint/features/auth/domain/usecases/sign_in.dart';
import 'package:photo_paint/features/auth/domain/usecases/sign_out.dart';
import 'package:photo_paint/features/auth/domain/usecases/sign_up.dart';
import 'package:photo_paint/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:dio/dio.dart';
import 'package:photo_paint/features/gallery/data/datasource/gallery_remote_datasource.dart';
import 'package:photo_paint/features/gallery/data/repositories/gallery_repository_impl.dart';
import 'package:photo_paint/features/gallery/domain/repositories/gallery_repository.dart';
import 'package:photo_paint/features/gallery/domain/usecases/get_list_images.dart';
import 'package:photo_paint/features/gallery/presentation/bloc/gallery_bloc.dart';
import 'package:photo_paint/features/paint/data/datasource/image_remote_datasource.dart';
import 'package:photo_paint/features/paint/data/datasource/noticifation_local_datasource.dart';
import 'package:photo_paint/features/paint/data/repositories/paint_repository_impl.dart';
import 'package:photo_paint/features/paint/domain/repositories/paint_repository.dart';
import 'package:photo_paint/features/paint/domain/usecases/save_image.dart';
import 'package:photo_paint/features/paint/domain/usecases/update_image.dart';
import 'package:photo_paint/features/paint/presentation/bloc/paint_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerLazySingleton(() => FirebaseAuth.instance);
  sl.registerLazySingleton(() => FirebaseDatabase.instance);
  sl.registerLazySingleton(() => FlutterLocalNotificationsPlugin());
  sl.registerLazySingleton<Dio>(() => Dio());

  sl.registerLazySingleton(() => ApiClient(dio: sl<Dio>()));

  sl.registerLazySingleton(
    () => AuthInterceptor(dio: sl<Dio>(), firebaseAuth: sl()),
  );

  final apiClient = sl<ApiClient>();
  await apiClient.initialize(AppConstants.baseIp);

  sl<Dio>().interceptors.add(sl<AuthInterceptor>());

  // Core
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl());

  auth();
  gallery();
  paint();
}

Future<void> auth() async {
  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(firebaseAuth: sl()),
  );
  sl.registerLazySingleton<UserRemoteDataSource>(
    () => UserRemoteDatasourceImpl(firebaseDatabase: sl()),
  );

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl(), sl(), sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => SignIn(sl()));
  sl.registerLazySingleton(() => CheckAuthStatus(sl()));
  sl.registerLazySingleton(() => SignOut(sl()));
  sl.registerLazySingleton(() => SignUp(sl()));

  // Bloc
  sl.registerFactory(
    () => AuthBloc(
      authRepository: sl(),
      signIn: sl(),
      checkAuthStatus: sl(),
      signOut: sl(),
      signUp: sl(),
    ),
  );
}

Future<void> gallery() async {
  // Data sources
  sl.registerLazySingleton<GalleryRemoteDataSource>(
    () => GalleryRemoteDataSourceImpl(
      firebaseAuth: sl(),
      apiClient: sl<ApiClient>(),
    ),
  );

  // Repository
  sl.registerLazySingleton<GalleryRepository>(
    () => GalleryRepositoryImpl(sl(), sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetListImages(sl()));

  // Bloc
  sl.registerFactory(() => GalleryBloc(getListImages: sl()));
}

Future<void> paint() async {
  // Data sources
  sl.registerLazySingleton<ImageRemoteDatasource>(
    () => ImageRemoteDatasourceImpl(firebaseDatabase: sl(), apiClient: sl()),
  );
  sl.registerLazySingleton<NotificationLocalDataSource>(
    () => NotificationLocalDataSourceImpl(notificationsPlugin: sl()),
  );
  sl<NotificationLocalDataSource>().initialize();

  // Repository
  sl.registerLazySingleton<PaintRepository>(
    () => PaintRepositoryImpl(
      notificationLocalDataSource: sl(),
      imageRemoteDatasource: sl(),
      networkInfo: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => SaveImage(sl()));
  sl.registerLazySingleton(() => UpdateImage(sl()));

  // Bloc
  sl.registerFactory(() => PaintBloc(saveImage: sl(), updateImage: sl()));
}
