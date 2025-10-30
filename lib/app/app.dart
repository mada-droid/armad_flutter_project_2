import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../injection_container.dart' as di;
import '../features/auth/presentation/bloc/auth_bloc.dart';
import '../features/job/presentation/bloc/job_bloc.dart';
import '../features/chat/presentation/bloc/chat_bloc.dart';
import '../features/user/presentation/bloc/user_bloc.dart';
import '../features/notification/presentation/bloc/notification_bloc.dart';
import '../features/location/presentation/bloc/location_bloc.dart';
import '../features/review/presentation/bloc/review_bloc.dart';
import 'routes.dart';
import 'theme.dart';

class Sani3yApp extends StatelessWidget {
  const Sani3yApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => di.sl<AuthBloc>()),
        BlocProvider(create: (_) => di.sl<JobBloc>()),
        BlocProvider(create: (_) => di.sl<ChatBloc>()),
        BlocProvider(create: (_) => di.sl<UserBloc>()),
        BlocProvider(create: (_) => di.sl<NotificationBloc>()),
        BlocProvider(create: (_) => di.sl<LocationBloc>()),
        BlocProvider(create: (_) => di.sl<ReviewBloc>()),
      ],
      child: MaterialApp(
        title: 'Sani3y',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        initialRoute: Routes.home,
        onGenerateRoute: Routes.generateRoute,
      ),
    );
  }
}
