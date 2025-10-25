import 'package:flutter/material.dart';
import '../features/home/presentation/pages/home_page.dart';
import '../features/auth/presentation/pages/login_page.dart';
import '../features/auth/presentation/pages/signup_page.dart';
import '../features/job/presentation/pages/post_job_page.dart';
import '../features/job/presentation/pages/browse_services_page.dart';
import '../features/job/presentation/pages/job_details_page.dart';
import '../features/job/presentation/pages/auction_page.dart';

class Routes {
  static const String home = '/';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String postJob = '/post-job';
  static const String browseServices = '/browse-services';
  static const String jobDetails = '/job-details';
  static const String auction = '/auction';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const HomePage());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case signup:
        return MaterialPageRoute(builder: (_) => const SignupPage());
      case postJob:
        return MaterialPageRoute(builder: (_) => const PostJobPage());
      case browseServices:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => BrowseServicesPage(isIndoor: args['isIndoor']),
        );
      case jobDetails:
        final jobId = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => JobDetailsPage(jobId: jobId),
        );
      case auction:
        final jobId = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => AuctionPage(jobId: jobId),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}