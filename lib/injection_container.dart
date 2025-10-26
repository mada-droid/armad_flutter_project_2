import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Core
import 'core/api/api_client.dart';

// Auth
import 'features/auth/data/datasources/auth_remote_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/domain/usecases/signup_usecase.dart';
import 'features/auth/domain/usecases/logout_usecase.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';

// Job
import 'features/job/data/datasources/job_remote_datasource.dart';
import 'features/job/data/repositories/job_repository_impl.dart';
import 'features/job/domain/repositories/job_repository.dart';
import 'features/job/domain/usecases/post_job_usecase.dart';
import 'features/job/domain/usecases/get_jobs_usecase.dart';
import 'features/job/domain/usecases/accept_offer_usecase.dart';
import 'features/job/presentation/bloc/job_bloc.dart';

// Chat
import 'features/chat/presentation/bloc/chat_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // ========== External ==========
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);

  final apiClient = ApiClient();
  sl.registerLazySingleton(() => apiClient.dio);

  // ========== AUTH FEATURE ==========
  // BLoC
  sl.registerFactory(() => AuthBloc(
        loginUseCase: sl(),
        signupUseCase: sl(),
        logoutUseCase: sl(),
      ));

  // Use Cases
  sl.registerLazySingleton(() => LoginUseCase(repository: sl()));
  sl.registerLazySingleton(() => SignupUseCase(repository: sl()));
  sl.registerLazySingleton(() => LogoutUseCase(repository: sl()));

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: sl()),
  );

  // Data Source
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(dio: sl()),
  );

  // ========== JOB FEATURE ==========
  // BLoC
  sl.registerFactory(() => JobBloc(
        postJobUseCase: sl(),
        getJobsUseCase: sl(),
        acceptOfferUseCase: sl(),
      ));

  // Use Cases
  sl.registerLazySingleton(() => PostJobUseCase(repository: sl()));
  sl.registerLazySingleton(() => GetJobsUseCase(repository: sl()));
  sl.registerLazySingleton(() => AcceptOfferUseCase(repository: sl()));

  // Repository
  sl.registerLazySingleton<JobRepository>(
    () => JobRepositoryImpl(remoteDataSource: sl()),
  );

  // Data Source
  sl.registerLazySingleton<JobRemoteDataSource>(
    () => JobRemoteDataSourceImpl(dio: sl()),
  );

  // ========== CHAT FEATURE ==========
  // BLoC
 sl.registerFactory(() => ChatBloc(
  getChatRoomsUseCase: sl(),
  getMessagesUseCase: sl(),
  sendMessageUseCase: sl(),
  chatRepository: sl(),
));

}