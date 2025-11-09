import 'package:flutter/material.dart';
import '../features/home/presentation/pages/home_page.dart';
import '../features/home/presentation/pages/main_navigation_page.dart';
import '../features/auth/presentation/pages/login_page.dart';
import '../features/auth/presentation/pages/signup_page.dart';
import '../features/job/presentation/pages/post_job_page.dart';
import '../features/job/presentation/pages/browse_services_page.dart';
import '../features/job/presentation/pages/job_details_page.dart';
import '../features/job/presentation/pages/auction_page.dart';
import '../features/chat/presentation/pages/chat_list_page.dart';
import '../features/user/presentation/pages/profile_page.dart';
import '../features/user/presentation/pages/portfolio_page.dart';
import '../features/notification/presentation/pages/notifications_page.dart';

// Create these if missing:
class MapPage extends StatelessWidget {
  const MapPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Map')),
      body: const Center(child: Text('Map feature coming soon')),
    );
  }
}

class WriteReviewPage extends StatelessWidget {
  final String jobId;
  final String handymanId;
  final String handymanName;

  const WriteReviewPage({
    Key? key,
    required this.jobId,
    required this.handymanId,
    required this.handymanName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Write Review')),
      body: const Center(child: Text('Review feature coming soon')),
    );
  }
}

class Routes {
  static const String home = '/';
  static const String mainNavigation = '/main';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String postJob = '/post-job';
  static const String browseServices = '/browse-services';
  static const String jobDetails = '/job-details';
  static const String auction = '/auction';
  static const String chatList = '/chat-list';
  static const String profile = '/profile';
  static const String portfolio = '/portfolio';
  static const String notifications = '/notifications';
  static const String map = '/map';
  static const String writeReview = '/write-review';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const HomePage());

      case mainNavigation:
        return MaterialPageRoute(builder: (_) => const MainNavigationPage());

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
      
      case chatList:
        return MaterialPageRoute(builder: (_) => const ChatListPage());
      
      case profile:
        final userId = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => ProfilePage(userId: userId),
        );
      
      case portfolio:
        final userId = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => PortfolioPage(userId: userId),
        );
      
      case notifications:
        return MaterialPageRoute(builder: (_) => const NotificationsPage());
      
      case map:
        return MaterialPageRoute(builder: (_) => const MapPage());
      
      case writeReview:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => WriteReviewPage(
            jobId: args['jobId'],
            handymanId: args['handymanId'],
            handymanName: args['handymanName'],
          ),
        );
      
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}