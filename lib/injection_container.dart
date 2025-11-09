import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// Core
import 'core/api/api_client.dart';

// Auth
import 'features/auth/data/datasources/auth_remote_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/domain/usecases/signup_usecase.dart';
import 'features/auth/domain/usecases/logout_usecase.dart';
import 'features/auth/domain/usecases/send_otp_usecase.dart';
import 'features/auth/domain/usecases/verify_otp_usecase.dart';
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
import 'features/chat/data/datasources/chat_remote_datasource.dart';
import 'features/chat/data/repositories/chat_repository_impl.dart';
import 'features/chat/domain/repositories/chat_repository.dart';
import 'features/chat/domain/usecases/get_chat_rooms_usecase.dart';
import 'features/chat/domain/usecases/get_messages_usecase.dart';
import 'features/chat/domain/usecases/send_message_usecase.dart';
import 'features/chat/presentation/bloc/chat_bloc.dart';

// User
import 'features/user/data/datasources/user_remote_datasource.dart';
import 'features/user/data/repositories/user_repository_impl.dart';
import 'features/user/domain/repositories/user_repository.dart';
import 'features/user/domain/usecases/get_user_profile_usecase.dart';
import 'features/user/domain/usecases/update_profile_usecase.dart';
import 'features/user/domain/usecases/upload_profile_image_usecase.dart';
import 'features/user/presentation/bloc/user_bloc.dart';

// Notification
import 'features/notification/data/datasources/notification_datasource.dart';
import 'features/notification/data/datasources/mock_notification_datasource.dart';
import 'features/notification/data/repositories/notification_repository_impl.dart';
import 'features/notification/domain/repositories/notification_repository.dart';
import 'features/notification/domain/usecases/get_notifications_usecase.dart';
import 'features/notification/domain/usecases/mark_as_read_usecase.dart';
import 'features/notification/presentation/bloc/notification_bloc.dart';

// Location
import 'features/location/data/datasources/location_datasource.dart';
import 'features/location/data/repositories/location_repository_impl.dart';
import 'features/location/domain/repositories/location_repository.dart';
import 'features/location/domain/usecases/get_current_location_usecase.dart';
import 'features/location/domain/usecases/get_nearby_handymen_usecase.dart';
import 'features/location/presentation/bloc/location_bloc.dart';

// Review
import 'features/review/data/datasources/review_remote_datasource.dart';
import 'features/review/data/repositories/review_repository_impl.dart';
import 'features/review/domain/repositories/review_repository.dart';
import 'features/review/domain/usecases/submit_review_usecase.dart';
import 'features/review/domain/usecases/get_reviews_usecase.dart';
import 'features/review/presentation/bloc/review_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // External Dependencies
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);

  final apiClient = ApiClient();
  sl.registerLazySingleton(() => apiClient.dio);

  // Skip Firebase Messaging initialization for now (requires Firebase configuration)
  // final firebaseMessaging = FirebaseMessaging.instance;
  // sl.registerLazySingleton(() => firebaseMessaging);

  final localNotifications = FlutterLocalNotificationsPlugin();
  sl.registerLazySingleton(() => localNotifications);

  // ========== AUTH FEATURE ==========
  sl.registerFactory(() => AuthBloc(
        loginUseCase: sl(),
        signupUseCase: sl(),
        logoutUseCase: sl(),
        sendOtpUseCase: sl(),
        verifyOtpUseCase: sl(),
      ));

  sl.registerLazySingleton(() => LoginUseCase(repository: sl()));
  sl.registerLazySingleton(() => SignupUseCase(repository: sl()));
  sl.registerLazySingleton(() => LogoutUseCase(repository: sl()));
  sl.registerLazySingleton(() => SendOtpUseCase(repository: sl()));
  sl.registerLazySingleton(() => VerifyOtpUseCase(repository: sl()));

  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(dio: sl()),
  );

  // ========== JOB FEATURE ==========
  sl.registerFactory(() => JobBloc(
        postJobUseCase: sl(),
        getJobsUseCase: sl(),
        acceptBidUseCase: sl(),
      ));

  sl.registerLazySingleton(() => PostJobUseCase(repository: sl()));
  sl.registerLazySingleton(() => GetJobsUseCase(repository: sl()));
  sl.registerLazySingleton(() => AcceptOfferUseCase(repository: sl()));

  sl.registerLazySingleton<JobRepository>(
    () => JobRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<JobRemoteDataSource>(
    () => JobRemoteDataSourceImpl(dio: sl()),
  );

  // ========== CHAT FEATURE ==========
  sl.registerFactory(() => ChatBloc(
        getChatRoomsUseCase: sl(),
        getMessagesUseCase: sl(),
        sendMessageUseCase: sl(),
        chatRepository: sl(),
      ));

  sl.registerLazySingleton(() => GetChatRoomsUseCase(repository: sl()));
  sl.registerLazySingleton(() => GetMessagesUseCase(repository: sl()));
  sl.registerLazySingleton(() => SendMessageUseCase(repository: sl()));

  sl.registerLazySingleton<ChatRepository>(
    () => ChatRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<ChatRemoteDataSource>(
    () => ChatRemoteDataSourceImpl(dio: sl()),
  );

  // ========== USER FEATURE ==========
  sl.registerFactory(() => UserBloc(
        getUserProfileUseCase: sl(),
        updateProfileUseCase: sl(),
        uploadProfileImageUseCase: sl(),
      ));

  sl.registerLazySingleton(() => GetUserProfileUseCase(repository: sl()));
  sl.registerLazySingleton(() => UpdateProfileUseCase(repository: sl()));
  sl.registerLazySingleton(() => UploadProfileImageUseCase(repository: sl()));

  sl.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<UserRemoteDataSource>(
    () => UserRemoteDataSourceImpl(dio: sl()),
  );

  // ========== NOTIFICATION FEATURE ========== (FIXED)
  sl.registerFactory(() => NotificationBloc(
        getNotificationsUseCase: sl(),
        markAsReadUseCase: sl(),
      ));

  sl.registerLazySingleton(() => GetNotificationsUseCase(repository: sl()));
  sl.registerLazySingleton(() => MarkAsReadUseCase(repository: sl()));

  sl.registerLazySingleton<NotificationRepository>(
    () => NotificationRepositoryImpl(remoteDataSource: sl()),
  );

  // Use mock notification datasource (Firebase not configured)
  sl.registerLazySingleton<NotificationRemoteDataSource>(
    () => MockNotificationRemoteDataSource(
      client: sl(),
    ),
  );

  // Initialize notifications
  try {
    await sl<NotificationRemoteDataSource>().initialize();
  } catch (e) {
    print('Failed to initialize notifications: $e');
  }

  // ========== LOCATION FEATURE ========== (FIXED)
  sl.registerFactory(() => LocationBloc(
        getCurrentLocationUseCase: sl(),
        getNearbyHandymenUseCase: sl(),
      ));

  sl.registerLazySingleton(() => GetCurrentLocationUseCase(repository: sl()));
  sl.registerLazySingleton(() => GetNearbyHandymenUseCase(repository: sl()));

  sl.registerLazySingleton<LocationRepository>(
    () => LocationRepositoryImpl(dataSource: sl()),
  );

  sl.registerLazySingleton<LocationDataSource>(
    () => LocationDataSourceImpl(client: sl()), // CHANGED TO 'client'
  );

  // ========== REVIEW FEATURE ==========
  sl.registerFactory(() => ReviewBloc(
        submitReviewUseCase: sl(),
        getReviewsUseCase: sl(),
      ));

  sl.registerLazySingleton(() => SubmitReviewUseCase(repository: sl()));
  sl.registerLazySingleton(() => GetReviewsUseCase(repository: sl()));

  sl.registerLazySingleton<ReviewRepository>(
    () => ReviewRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<ReviewRemoteDataSource>(
    () => ReviewRemoteDataSourceImpl(dio: sl()),
  );
}
