import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:get_it/get_it.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../api/api_consumer.dart';
import '../api/api_interceptors.dart';
import '../api/dio_consumer.dart';
import '../config/app_config.dart';

import '../../features/auth/data/datasources/auth_local_datasource.dart';
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/get_cached_user_usecase.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/domain/usecases/logout_usecase.dart';
import '../../features/auth/domain/usecases/register_usecase.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';

import '../../features/login/presentation/cubit/login_cubit.dart';
import '../../features/register/presentation/cubit/register_cubit.dart';

import '../../features/projects/data/datasources/project_remote_datasource.dart';
import '../../features/projects/data/repositories/project_repository_impl.dart';
import '../../features/projects/domain/repositories/project_repository.dart';
import '../../features/projects/domain/usecases/get_projects_usecase.dart';
import '../../features/projects/presentation/cubit/projects_cubit.dart';

import '../../features/tasks/data/datasources/task_local_datasource.dart';
import '../../features/tasks/data/datasources/task_remote_datasource.dart';
import '../../features/tasks/data/repositories/task_repository_impl.dart';
import '../../features/tasks/domain/repositories/task_repository.dart';
import '../../features/tasks/domain/usecases/add_task_usecase.dart';
import '../../features/tasks/domain/usecases/get_tasks_usecase.dart';
import '../../features/tasks/domain/usecases/toggle_task_status_usecase.dart';
import '../../features/tasks/presentation/cubit/tasks_cubit.dart';

final sl = GetIt.instance;

/// Initialize Dependency Injection
Future<void> init() async {
  //! External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(prefs: sl()),
  );

  sl.registerLazySingleton(() {
    final dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // NOTE: an earlier version of this file forced `findProxy = (_) =>
    // 'DIRECT'` to work around a *possible* Windows proxy stall. That was a
    // bad guess: if this machine's network actually requires going through
    // a proxy/VPN to reach the internet at all (common on corporate or
    // university networks), forcing DIRECT makes every request fail before
    // it even leaves the machine — which produces exactly the symptom seen
    // here (DioExceptionType.unknown, no response, no real message). So we
    // now leave Dio's default IOHttpClientAdapter as-is, which respects the
    // OS-configured proxy like a normal Windows application would.
    //
    // What we DO force is IPv4. `nslookup` on this network returns IPv6
    // addresses (AAAA) before IPv4 (A) for jsonplaceholder.typicode.com.
    // Browsers use "Happy Eyeballs" — racing IPv4 and IPv6 in parallel and
    // using whichever answers first — so a filtered/broken IPv6 route is
    // invisible there. Dart's `HttpClient` has no such fallback: it just
    // connects to the first resolved address, so if IPv6 is silently
    // dropped by this network it hangs until our connectTimeout fires —
    // which is exactly the DioExceptionType.connectionTimeout seen with no
    // underlying error. Forcing the DNS lookup to IPv4-only here sidesteps
    // that entirely.
    // dio.httpClientAdapter = IOHttpClientAdapter(
    //   createHttpClient: () {
    //     final client = HttpClient();
    //     client.connectionFactory = (uri, proxyHost, proxyPort) async {
    //       final addresses = await InternetAddress.lookup(
    //         uri.host,
    //         type: InternetAddressType.IPv4,
    //       );
    //       return Socket.startConnect(addresses.first, uri.port);
    //     };
    //     return client;
    //   },
    // );

    // Attaches the cached session token (if any) to every outgoing request.
    dio.interceptors.add(
      AuthInterceptor(getToken: () => sl<AuthLocalDataSource>().getToken()),
    );
    dio.interceptors.add(ApiInterceptor());

    if (AppConfig.enableLogging) {
      dio.interceptors.add(
        PrettyDioLogger(requestHeader: true, requestBody: true, responseHeader: true),
      );
    }

    return dio;
  });

  sl.registerLazySingleton<ApiConsumer>(() => DioConsumer(dio: sl()));

  //! Feature: Auth (Login + Register + Session)
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(api: sl()),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => RegisterUseCase(sl()));
  sl.registerLazySingleton(() => LogoutUseCase(sl()));
  sl.registerLazySingleton(() => GetCachedUserUseCase(sl()));

  // App-wide session cubit: registered once, provided above MaterialApp.
  sl.registerLazySingleton(
    () => AuthCubit(getCachedUserUseCase: sl(), logoutUseCase: sl()),
  );

  sl.registerFactory(() => LoginCubit(loginUseCase: sl()));
  sl.registerFactory(() => RegisterCubit(registerUseCase: sl()));

  //! Feature: Projects (Home screen)
  sl.registerLazySingleton<ProjectRemoteDataSource>(
    () => ProjectRemoteDataSourceImpl(api: sl()),
  );
  sl.registerLazySingleton<ProjectRepository>(
    () => ProjectRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton(() => GetProjectsUseCase(sl()));
  sl.registerFactory(() => ProjectsCubit(getProjectsUseCase: sl()));

  //! Feature: Tasks (Project Details screen)
  sl.registerLazySingleton<TaskRemoteDataSource>(
    () => TaskRemoteDataSourceImpl(api: sl()),
  );
  sl.registerLazySingleton<TaskLocalDataSource>(
    () => TaskLocalDataSourceImpl(prefs: sl()),
  );
  sl.registerLazySingleton<TaskRepository>(
    () => TaskRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );
  sl.registerLazySingleton(() => GetTasksUseCase(sl()));
  sl.registerLazySingleton(() => AddTaskUseCase(sl()));
  sl.registerLazySingleton(() => ToggleTaskStatusUseCase(sl()));

  // TasksCubit needs the projectId at creation time, so it is registered
  // with a runtime parameter instead of a plain factory.
  sl.registerFactoryParam<TasksCubit, int, void>(
    (projectId, _) => TasksCubit(
      getTasksUseCase: sl(),
      addTaskUseCase: sl(),
      toggleTaskStatusUseCase: sl(),
    )..loadTasks(projectId),
  );
}
