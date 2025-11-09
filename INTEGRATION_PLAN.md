# Handyman Marketplace - Backend Integration & Performance Optimization Plan

**Goal**: Connect Flutter app to your 17 microservices backend with ZERO lag and buttery-smooth performance.

**Current Status**: App uses mock data. Backend is ready with all databases running.

---

## 🎯 Phase 1: Performance-First Architecture Updates

### 1.1 Image Optimization (CRITICAL for smooth transitions)

**Problem**: Large exterior/interior images can cause lag
**Solution**: Optimize and pre-cache images

#### Action Items:

**A. Optimize Image Assets**
```bash
# Install ImageMagick or use online tools
# Target: exterior.png and interior.png should be <500KB each

# For exterior.png
convert exterior.png -quality 85 -resize 1920x1080 exterior_optimized.png

# For interior.png
convert interior.png -quality 85 -resize 1920x1080 interior_optimized.png
```

**B. Update Home Page for Pre-caching**
File: `lib/features/home/presentation/pages/home_page.dart`

Add to initState():
```dart
@override
void initState() {
  super.initState();

  // Pre-cache images for instant transitions
  precacheImage(const AssetImage('assets/images/exterior.png'), context);
  precacheImage(const AssetImage('assets/images/interior.png'), context);

  _controller = AnimationController(
    duration: const Duration(milliseconds: 1200),
    vsync: this,
  );
  _animation = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeInOutCubic,
  );
}
```

**C. Use RepaintBoundary for Smooth Animations**
Wrap animated widgets:
```dart
RepaintBoundary(
  child: AnimatedBuilder(
    animation: _animation,
    builder: (context, child) {
      // Your animation code
    },
  ),
)
```

---

### 1.2 Network Layer Optimization

**File**: `lib/core/api/api_client.dart`

**Updates Needed**:

```dart
class ApiClient {
  static Dio createDio() {
    final dio = Dio(BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 15), // Reduced from 30
      receiveTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 15),

      // PERFORMANCE: Enable HTTP/2
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    ));

    // PERFORMANCE: Add caching interceptor
    dio.interceptors.add(DioCacheInterceptor(
      options: CacheOptions(
        store: MemCacheStore(),
        maxStale: const Duration(days: 7),
        policy: CachePolicy.request,
      ),
    ));

    // Auth interceptor
    dio.interceptors.add(AuthInterceptor());

    // Logging (disable in production)
    if (kDebugMode) {
      dio.interceptors.add(LoggingInterceptor());
    }

    return dio;
  }
}
```

**New Dependency Required**:
```yaml
# pubspec.yaml
dependencies:
  dio_cache_interceptor: ^3.5.0
  dio_cache_interceptor_hive_store: ^3.2.2
```

---

### 1.3 State Management Optimization

**File**: `lib/app/app.dart`

**Update BLoC Providers with Lazy Loading**:
```dart
MultiBlocProvider(
  providers: [
    // CRITICAL: Always-on BLoCs
    BlocProvider(create: (_) => di.sl<AuthBloc>()..add(CheckAuthStatus())),
    BlocProvider(create: (_) => di.sl<NotificationBloc>()),

    // PERFORMANCE: Lazy-load non-critical BLoCs only when needed
    // Remove from here and add them per-screen basis
  ],
  child: MaterialApp(...)
)
```

**Per-Screen BLoC Pattern**:
```dart
// Example: PostJobPage
BlocProvider(
  create: (_) => di.sl<JobBloc>(),
  child: PostJobPage(),
)
```

---

### 1.4 Image Loading Optimization

**Replace all NetworkImage/Image.network with CachedNetworkImage**:

```dart
CachedNetworkImage(
  imageUrl: imageUrl,
  placeholder: (context, url) => Shimmer.fromColors(
    baseColor: Colors.grey[300]!,
    highlightColor: Colors.grey[100]!,
    child: Container(color: Colors.white),
  ),
  errorWidget: (context, url, error) => Icon(Icons.error),
  memCacheHeight: 800, // PERFORMANCE: Limit memory usage
  memCacheWidth: 800,
  maxHeightDiskCache: 1000,
  maxWidthDiskCache: 1000,
)
```

---

### 1.5 List Performance (Job Lists, Chat Lists)

**Use ListView.builder with proper keys**:

```dart
ListView.builder(
  // PERFORMANCE: Add cache extent
  cacheExtent: 1000,
  itemCount: jobs.length,
  itemBuilder: (context, index) {
    return JobCard(
      key: ValueKey(jobs[index].id), // CRITICAL for performance
      job: jobs[index],
    );
  },
)
```

**For complex lists, use AutomaticKeepAliveClientMixin**:
```dart
class JobCard extends StatefulWidget {
  // ...
}

class _JobCardState extends State<JobCard> with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true; // Keep widget alive when scrolling

  @override
  Widget build(BuildContext context) {
    super.build(context); // MUST call this
    // Widget code
  }
}
```

---

## 🔧 Phase 2: Backend Service Integration

### 2.1 Update API Base URLs

**File**: `lib/core/api/api_constants.dart`

**REPLACE with**:
```dart
class ApiConstants {
  // Microservices Gateway (use API Gateway on port 8080)
  static const String baseUrl = 'http://localhost:8080/api';

  // OR individual service URLs (if not using gateway)
  static const String authServiceUrl = 'http://localhost:8081/api/v1';
  static const String userServiceUrl = 'http://localhost:8082/api/v1';
  static const String jobServiceUrl = 'http://localhost:8083/api/v1';
  static const String locationServiceUrl = 'http://localhost:8084/api/v1';
  static const String paymentServiceUrl = 'http://localhost:8085/api/v1';
  static const String notificationServiceUrl = 'http://localhost:8086/api/v1';
  static const String ratingServiceUrl = 'http://localhost:8087/api/v1';
  static const String aiServiceUrl = 'http://localhost:8088/api/v1';
  static const String socialFeedServiceUrl = 'http://localhost:8089/api/v1';
  static const String matchingServiceUrl = 'http://localhost:8090/api/v1';
  static const String aiCommServiceUrl = 'http://localhost:8091/api/v1';
  static const String complaintServiceUrl = 'http://localhost:8092/api/v1';
  static const String adminServiceUrl = 'http://localhost:8093/api/v1';
  static const String mediaServiceUrl = 'http://localhost:8094/api/v1';
  static const String insuranceServiceUrl = 'http://localhost:8095/api/v1';
  static const String scheduleServiceUrl = 'http://localhost:8096/api/v1';
  static const String profileServiceUrl = 'http://localhost:8097/api/v1';

  // WebSocket (for real-time features)
  static const String websocketUrl = 'ws://localhost:8089/ws';

  // Auth endpoints (Port 8081)
  static const String login = '/auth/login';
  static const String signup = '/auth/register';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh';

  // User endpoints (Port 8082)
  static const String userProfile = '/users/profile';
  static const String updateProfile = '/users/profile';
  static const String userById = '/users/{id}';

  // Job endpoints (Port 8083)
  static const String jobs = '/jobs';
  static const String postJob = '/jobs';
  static const String jobById = '/jobs/{id}';
  static const String nearbyJobs = '/jobs/nearby';
  static const String updateJob = '/jobs/{id}';
  static const String deleteJob = '/jobs/{id}';

  // Job Bids (replace "offers" with "bids")
  static const String bids = '/job-bids';
  static const String submitBid = '/job-bids';
  static const String acceptBid = '/job-bids/{id}/accept';
  static const String rejectBid = '/job-bids/{id}/reject';

  // AI Analysis endpoints (Port 8088)
  static const String analyzeImage = '/ai/analyze-image';
  static const String analyzeVideo = '/ai/analyze-video';
  static const String analyzeText = '/ai/analyze-description';

  // Social Feed endpoints (Port 8089)
  static const String feed = '/feed';
  static const String createPost = '/feed/posts';
  static const String likePost = '/feed/posts/{id}/like';
  static const String commentPost = '/feed/posts/{id}/comments';

  // Matching endpoints (Port 8090)
  static const String matchHandymen = '/matching/find-matches';
  static const String getMatches = '/matching/jobs/{jobId}/matches';

  // Notification endpoints (Port 8086)
  static const String notifications = '/notifications';
  static const String markAsRead = '/notifications/{id}/read';
  static const String markAllRead = '/notifications/mark-all-read';

  // Location endpoints (Port 8084)
  static const String updateLocation = '/location/update';
  static const String nearbyHandymen = '/location/nearby-handymen';
  static const String governorates = '/location/governorates';
  static const String cities = '/location/cities';

  // Payment endpoints (Port 8085)
  static const String createPayment = '/payments';
  static const String paymentHistory = '/payments/history';
  static const String escrow = '/payments/escrow';

  // Rating endpoints (Port 8087 - replace "reviews")
  static const String ratings = '/ratings';
  static const String submitRating = '/ratings';
  static const String getRatingsByUser = '/ratings/user/{userId}';
  static const String getRatingStats = '/ratings/stats/{userId}';

  // Media endpoints (Port 8094)
  static const String uploadMedia = '/media/upload';
  static const String getMedia = '/media/{id}';
  static const String deleteMedia = '/media/{id}';

  // Profile endpoints (Port 8097)
  static const String profiles = '/profiles';
  static const String profileByUserId = '/profiles/{userId}';
  static const String updateProfileDetails = '/profiles/{userId}';
  static const String addPortfolio = '/profiles/{userId}/portfolio';
  static const String addCertification = '/profiles/{userId}/certifications';
  static const String searchProfiles = '/profiles/search';
  static const String topRatedProfiles = '/profiles/top-rated';

  // Schedule endpoints (Port 8096)
  static const String availability = '/schedule/availability';
  static const String appointments = '/schedule/appointments';
  static const String bookAppointment = '/schedule/appointments';
  static const String cancelAppointment = '/schedule/appointments/{id}/cancel';

  // Complaint endpoints (Port 8092)
  static const String complaints = '/complaints';
  static const String submitComplaint = '/complaints';
  static const String getComplaint = '/complaints/{id}';

  // Insurance endpoints (Port 8095)
  static const String warranties = '/warranties';
  static const String warrantyClaims = '/warranties/claims';
  static const String insurancePolicies = '/insurance/policies';
}
```

---

### 2.2 Update Data Models to Match Backend

**Priority Models to Update**:

#### A. User Model
File: `lib/features/user/data/models/user_model.dart`

Your backend uses:
```json
{
  "id": "uuid",
  "email": "string",
  "firstName": "string",
  "lastName": "string",
  "phoneNumber": "string",
  "role": "CLIENT|HANDYMAN|ADMIN",
  "status": "ACTIVE|INACTIVE|SUSPENDED",
  "profileImageUrl": "string"
}
```

Flutter model needs:
```dart
class UserModel extends User {
  const UserModel({
    required String id,
    required String email,
    required String firstName,
    required String lastName,
    String? phoneNumber,
    required UserType userType, // Map from role
    String? profileImageUrl,
  }) : super(
    id: id,
    email: email,
    name: '$firstName $lastName',
    phoneNumber: phoneNumber,
    userType: userType,
    profileImageUrl: profileImageUrl,
  );

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      email: json['email'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      phoneNumber: json['phoneNumber'],
      userType: _mapRoleToUserType(json['role']),
      profileImageUrl: json['profileImageUrl'],
    );
  }

  static UserType _mapRoleToUserType(String role) {
    switch (role.toUpperCase()) {
      case 'CLIENT':
        return UserType.client;
      case 'HANDYMAN':
        return UserType.handyman;
      case 'ADMIN':
        return UserType.admin;
      default:
        return UserType.client;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'firstName': name.split(' ').first,
      'lastName': name.split(' ').length > 1 ? name.split(' ').last : '',
      'phoneNumber': phoneNumber,
      'role': userType.name.toUpperCase(),
      'profileImageUrl': profileImageUrl,
    };
  }
}
```

#### B. Job Model
File: `lib/features/job/data/models/job_model.dart`

Backend response:
```json
{
  "id": "uuid",
  "clientId": "uuid",
  "title": "string",
  "description": "string",
  "category": "string",
  "status": "OPEN|ASSIGNED|IN_PROGRESS|COMPLETED",
  "budgetMin": 100.00,
  "budgetMax": 500.00,
  "city": "Cairo",
  "governorate": "Cairo",
  "scheduledStart": "2025-11-05T10:00:00",
  "images": ["url1", "url2"]
}
```

Update Flutter model:
```dart
factory JobModel.fromJson(Map<String, dynamic> json) {
  return JobModel(
    id: json['id'],
    title: json['title'],
    description: json['description'],
    initialPrice: json['budgetMax']?.toDouble() ?? 0.0,
    status: _mapStatus(json['status']),
    userId: json['clientId'],
    category: json['category'] ?? 'General',
    createdAt: DateTime.parse(json['createdAt']),
    scheduledDate: json['scheduledStart'] != null
      ? DateTime.parse(json['scheduledStart'])
      : null,
    images: List<String>.from(json['images'] ?? []),
    location: '${json['city']}, ${json['governorate']}',
  );
}
```

#### C. Offer/Bid Model
File: `lib/features/job/data/models/offer_model.dart`

**Rename to**: `bid_model.dart`

Backend uses `/job-bids`:
```json
{
  "id": "uuid",
  "jobId": "uuid",
  "handymanId": "uuid",
  "bidAmount": 250.00,
  "message": "I can do this",
  "status": "PENDING|ACCEPTED|REJECTED",
  "createdAt": "2025-11-05T10:00:00"
}
```

---

### 2.3 Disable Mock Data

**Critical Files to Update**:

1. **Auth Remote Datasource**
   File: `lib/features/auth/data/datasources/auth_remote_datasource.dart`

   Change:
   ```dart
   final bool useMockData = false; // Was true
   ```

2. **Job Remote Datasource**
   File: `lib/features/job/data/datasources/job_remote_datasource.dart`

   Change:
   ```dart
   final bool useMockData = false; // Was true
   ```

3. **Repeat for ALL datasources**:
   - `chat_remote_datasource.dart`
   - `user_remote_datasource.dart`
   - `notification_remote_datasource.dart`
   - `location_remote_datasource.dart`
   - `review_remote_datasource.dart`

---

### 2.4 Add Missing Services

Your Flutter app expects these services that don't exist in backend:

#### A. Chat Service (MISSING)
**Backend Needs**: Real-time chat service on port 8098

**Options**:
1. **Quick Solution**: Use existing Social Feed Service (8089) for messages
2. **Proper Solution**: Create new Chat Service

**For now, map to Social Feed**:
```dart
// In api_constants.dart
static const String chatServiceUrl = socialFeedServiceUrl; // Temporary
```

#### B. Update API Gateway Routes
File: `infrastructure/api-gateway/src/main/resources/application.yml`

Add route for Profile Service:
```yaml
- id: profile-service
  uri: lb://PROFILE-SERVICE
  predicates:
    - Path=/api/v1/profiles/**
  filters:
    - StripPrefix=2
```

---

## 🎨 Phase 3: UI/UX Performance Enhancements

### 3.1 Exterior/Interior Transition Optimization

**Current Implementation**: Already good (1.2s cubic easing)

**Enhancements**:

**File**: `lib/features/home/presentation/pages/home_page.dart`

```dart
class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  bool _showInterior = false;
  late AnimationController _controller;
  late Animation<double> _animation;

  // PERFORMANCE: Pre-build widgets
  late Widget _exteriorView;
  late Widget _interiorView;

  @override
  void initState() {
    super.initState();

    // Pre-cache images FIRST
    _precacheImages();

    // Pre-build views for instant switching
    _exteriorView = const ExteriorView();
    _interiorView = const InteriorView();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000), // Reduced to 1s for snappier feel
      vsync: this,
    );

    // Use easeInOutQuart for smoother feel
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOutQuart,
    );
  }

  Future<void> _precacheImages() async {
    await Future.wait([
      precacheImage(const AssetImage('assets/images/exterior.png'), context),
      precacheImage(const AssetImage('assets/images/interior.png'), context),
      // Pre-cache button icons too
      precacheImage(const AssetImage('assets/images/ARMAD_Logo.png'), context),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // PERFORMANCE: Prevent unnecessary rebuilds
      body: RepaintBoundary(
        child: Stack(
          children: [
            // Background with smooth wipe
            _buildAnimatedBackground(),

            // Content overlay
            SafeArea(
              child: AnimatedBuilder(
                animation: _animation,
                builder: (context, child) {
                  return _showInterior ? _interiorView : _exteriorView;
                },
              ),
            ),

            // Toggle buttons
            _buildToggleButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildAnimatedBackground() {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Stack(
          children: [
            // Exterior background (always rendered)
            Positioned.fill(
              child: Image.asset(
                'assets/images/exterior_with_BG.png',
                fit: BoxFit.cover,
              ),
            ),

            // Interior background with wipe effect
            ClipPath(
              clipper: WipeClipper(_animation.value),
              child: Image.asset(
                'assets/images/Interior_with_BG.png',
                fit: BoxFit.cover,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildToggleButtons() {
    return Positioned(
      top: 20,
      left: 20,
      right: 20,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildButton('Outdoor', false),
          _buildButton('Indoor', true),
        ],
      ),
    );
  }

  Widget _buildButton(String label, bool isIndoor) {
    final isActive = _showInterior == isIndoor;

    return GestureDetector(
      onTap: () {
        if (!isActive) {
          // PERFORMANCE: Haptic feedback for better UX
          HapticFeedback.lightImpact();
          _toggleView(isIndoor);
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: isActive
            ? Colors.blue.withOpacity(0.8)
            : Colors.white.withOpacity(0.3),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: Colors.white,
            width: 2,
          ),
          // PERFORMANCE: Use BoxShadow sparingly
          boxShadow: isActive ? [
            BoxShadow(
              color: Colors.blue.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ] : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
```

**Add import**:
```dart
import 'package:flutter/services.dart'; // For HapticFeedback
```

---

### 3.2 Custom WipeClipper Optimization

**File**: `lib/core/widgets/wipe_clipper.dart`

```dart
import 'package:flutter/material.dart';

class WipeClipper extends CustomClipper<Path> {
  final double progress;

  WipeClipper(this.progress);

  @override
  Path getClip(Size size) {
    final path = Path();

    // PERFORMANCE: Simple rectangular wipe (no complex curves)
    final wipeWidth = size.width * progress;

    path.moveTo(0, 0);
    path.lineTo(wipeWidth, 0);
    path.lineTo(wipeWidth, size.height);
    path.lineTo(0, size.height);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(WipeClipper oldClipper) {
    // PERFORMANCE: Only reclip if progress changed significantly
    return (progress - oldClipper.progress).abs() > 0.01;
  }
}
```

---

### 3.3 Glass Button Performance

**File**: `lib/core/widgets/glass_button.dart`

```dart
import 'dart:ui';
import 'package:flutter/material.dart';

class GlassButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final Color? color;

  const GlassButton({
    Key? key,
    required this.label,
    required this.icon,
    required this.onTap,
    this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: RepaintBoundary( // PERFORMANCE: Isolate expensive blur
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 10,
              sigmaY: 10,
              tileMode: TileMode.clamp, // PERFORMANCE: Prevent edge artifacts
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 16,
              ),
              decoration: BoxDecoration(
                color: (color ?? Colors.white).withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.white.withOpacity(0.3),
                  width: 1.5,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, color: Colors.white, size: 24),
                  const SizedBox(width: 12),
                  Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
```

---

## 📱 Phase 4: New Files & Features

### 4.1 Service Health Check

**New File**: `lib/core/api/service_health_checker.dart`

```dart
import 'package:dio/dio.dart';

class ServiceHealthChecker {
  final Dio dio;

  ServiceHealthChecker(this.dio);

  Future<Map<String, bool>> checkAllServices() async {
    final services = {
      'auth': 'http://localhost:8081/actuator/health',
      'user': 'http://localhost:8082/actuator/health',
      'job': 'http://localhost:8083/actuator/health',
      'location': 'http://localhost:8084/actuator/health',
      'payment': 'http://localhost:8085/actuator/health',
      'notification': 'http://localhost:8086/actuator/health',
      'rating': 'http://localhost:8087/actuator/health',
      'ai': 'http://localhost:8088/actuator/health',
      'social': 'http://localhost:8089/actuator/health',
      'matching': 'http://localhost:8090/actuator/health',
      'ai-comm': 'http://localhost:8091/actuator/health',
      'complaint': 'http://localhost:8092/actuator/health',
      'admin': 'http://localhost:8093/actuator/health',
      'media': 'http://localhost:8094/actuator/health',
      'insurance': 'http://localhost:8095/actuator/health',
      'schedule': 'http://localhost:8096/actuator/health',
      'profile': 'http://localhost:8097/actuator/health',
    };

    final results = <String, bool>{};

    await Future.wait(
      services.entries.map((entry) async {
        try {
          final response = await dio.get(
            entry.value,
            options: Options(
              receiveTimeout: const Duration(seconds: 3),
              sendTimeout: const Duration(seconds: 3),
            ),
          );
          results[entry.key] = response.statusCode == 200;
        } catch (e) {
          results[entry.key] = false;
        }
      }),
    );

    return results;
  }
}
```

---

### 4.2 Connection State Manager

**New File**: `lib/core/utils/connection_manager.dart`

```dart
import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';

class ConnectionManager {
  static final ConnectionManager _instance = ConnectionManager._internal();
  factory ConnectionManager() => _instance;
  ConnectionManager._internal();

  final Connectivity _connectivity = Connectivity();
  final StreamController<bool> _connectionController =
      StreamController<bool>.broadcast();

  Stream<bool> get connectionStream => _connectionController.stream;
  bool _isConnected = true;

  void init() {
    _connectivity.onConnectivityChanged.listen((result) {
      final wasConnected = _isConnected;
      _isConnected = result != ConnectivityResult.none;

      if (wasConnected != _isConnected) {
        _connectionController.add(_isConnected);
      }
    });
  }

  bool get isConnected => _isConnected;

  void dispose() {
    _connectionController.close();
  }
}
```

**Add Dependency**:
```yaml
# pubspec.yaml
dependencies:
  connectivity_plus: ^5.0.2
```

---

### 4.3 Performance Monitor (Debug Only)

**New File**: `lib/core/utils/performance_monitor.dart`

```dart
import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';

class PerformanceMonitor {
  static final PerformanceMonitor _instance = PerformanceMonitor._internal();
  factory PerformanceMonitor() => _instance;
  PerformanceMonitor._internal();

  final List<Duration> _frameTimes = [];
  int _droppedFrames = 0;

  void startMonitoring() {
    if (!kDebugMode) return;

    SchedulerBinding.instance.addTimingsCallback((timings) {
      for (final timing in timings) {
        final frameDuration = timing.totalSpan;
        _frameTimes.add(frameDuration);

        // 60 FPS = 16.67ms per frame
        if (frameDuration.inMilliseconds > 16) {
          _droppedFrames++;
          debugPrint('⚠️ Frame took ${frameDuration.inMilliseconds}ms (dropped frame)');
        }
      }

      // Keep only last 100 frames
      if (_frameTimes.length > 100) {
        _frameTimes.removeRange(0, _frameTimes.length - 100);
      }
    });
  }

  double get averageFrameTime {
    if (_frameTimes.isEmpty) return 0;
    final total = _frameTimes.fold<int>(
      0,
      (sum, duration) => sum + duration.inMicroseconds,
    );
    return total / _frameTimes.length / 1000; // in milliseconds
  }

  int get droppedFrames => _droppedFrames;

  void reset() {
    _frameTimes.clear();
    _droppedFrames = 0;
  }

  void printStats() {
    if (!kDebugMode) return;
    debugPrint('''
    📊 Performance Stats:
    - Average frame time: ${averageFrameTime.toStringAsFixed(2)}ms
    - Dropped frames: $_droppedFrames
    - Target: <16.67ms per frame (60 FPS)
    ''');
  }
}
```

**Usage in main.dart**:
```dart
void main() {
  if (kDebugMode) {
    PerformanceMonitor().startMonitoring();
  }

  runApp(const MyApp());
}
```

---

### 4.4 Optimized Job Posting with AI

**Update File**: `lib/features/job/presentation/pages/post_job_page.dart`

**Add debouncing for AI analysis**:
```dart
import 'dart:async';

class _PostJobPageState extends State<PostJobPage> {
  Timer? _debounceTimer;

  void _analyzeImageWithDebounce(File imageFile) {
    // Cancel previous timer
    _debounceTimer?.cancel();

    // Wait 500ms before analyzing (avoid multiple rapid calls)
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      context.read<JobBloc>().add(AnalyzeJobImage(imageFile));
    });
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }
}
```

---

## 🚦 Phase 5: Testing & Deployment Checklist

### 5.1 Performance Testing

**Checklist**:
- [ ] Home page exterior/interior transition <1 second
- [ ] No frame drops during animation (monitor with Performance Overlay)
- [ ] Images load instantly (pre-cached)
- [ ] List scrolling at 60 FPS
- [ ] API calls respond in <500ms
- [ ] App size <50MB
- [ ] Memory usage <200MB during normal use

**Enable Performance Overlay** (Debug only):
```dart
MaterialApp(
  showPerformanceOverlay: true, // Shows FPS
  // ...
)
```

---

### 5.2 Backend Connection Testing

**Test Sequence**:

1. **Start all backend services**:
```bash
cd infrastructure/database
docker-compose up -d
```

2. **Verify services are up**:
```bash
curl http://localhost:8081/actuator/health
curl http://localhost:8083/actuator/health
# ... check all 17 services
```

3. **Run Flutter app**:
```bash
cd armad_flutter_app
flutter run
```

4. **Test critical flows**:
- [ ] Login with test user
- [ ] Create new job
- [ ] Upload image for AI analysis
- [ ] Browse jobs
- [ ] Submit bid
- [ ] Send message
- [ ] Receive notification

---

### 5.3 Configuration Changes Summary

**Files to Update (Priority Order)**:

1. ✅ `lib/core/api/api_constants.dart` - Update ALL URLs
2. ✅ `lib/features/auth/data/datasources/auth_remote_datasource.dart` - Set `useMockData = false`
3. ✅ `lib/features/job/data/datasources/job_remote_datasource.dart` - Set `useMockData = false`
4. ✅ `lib/features/job/data/models/offer_model.dart` - Rename to `bid_model.dart`
5. ✅ `lib/features/user/data/models/user_model.dart` - Update JSON mapping
6. ✅ `lib/features/job/data/models/job_model.dart` - Update JSON mapping
7. ✅ `lib/core/api/api_client.dart` - Add cache interceptor
8. ✅ `lib/features/home/presentation/pages/home_page.dart` - Add precaching
9. ✅ `pubspec.yaml` - Add new dependencies

**New Files to Create**:
1. ✅ `lib/core/api/service_health_checker.dart`
2. ✅ `lib/core/utils/connection_manager.dart`
3. ✅ `lib/core/utils/performance_monitor.dart`

---

## 🎯 Performance Targets

### Target Metrics:
- **Home Page Load**: <500ms
- **Exterior/Interior Transition**: <1000ms (smooth 60 FPS)
- **Image Loading**: <100ms (with cache)
- **API Response**: <500ms average
- **List Scroll**: 60 FPS constant
- **Memory Usage**: <200MB
- **App Size**: <50MB

### How to Achieve:
- ✅ Pre-cache all images
- ✅ Use RepaintBoundary on expensive widgets
- ✅ Add HTTP caching
- ✅ Lazy load BLoCs
- ✅ Use ListView.builder with keys
- ✅ Compress images (<500KB each)
- ✅ Debounce API calls
- ✅ Use const constructors everywhere possible

---

## 📝 Final Notes

### Quick Start Commands:

**1. Update dependencies**:
```bash
cd armad_flutter_app
flutter pub get
```

**2. Generate code**:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

**3. Run with performance profiling**:
```bash
flutter run --profile
```

**4. Check performance**:
```dart
// In app, enable overlay
MaterialApp(showPerformanceOverlay: true)
```

### Production Optimizations:

**Before release**:
```bash
# 1. Obfuscate code
flutter build apk --obfuscate --split-debug-info=build/debug-info

# 2. Analyze size
flutter build apk --analyze-size

# 3. Run in release mode
flutter run --release
```

---

## 🎉 Success Criteria

Your app will be ready when:
- ✅ Exterior/interior animation is buttery smooth (60 FPS)
- ✅ All 17 backend services connected
- ✅ Mock data completely replaced
- ✅ No lag during scrolling
- ✅ Images load instantly
- ✅ API calls are fast (<500ms)
- ✅ Zero frame drops in normal use

**Estimated Timeline**:
- Phase 1 (Performance): 2 days
- Phase 2 (Backend Integration): 3 days
- Phase 3 (UI Polish): 2 days
- Phase 4 (New Features): 2 days
- Phase 5 (Testing): 1 day

**Total**: ~10 days for complete integration

---

**Priority Order**:
1. Image optimization (affects transition smoothness) ⚡
2. API URL updates (enables backend connection) 🔌
3. Disable mock data (switches to real data) 🔄
4. Performance monitoring (ensures smooth operation) 📊
5. New features (enhances functionality) ✨
