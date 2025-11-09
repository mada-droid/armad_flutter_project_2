/// API Constants for Handyman Marketplace Backend Services
/// All endpoints mapped to microservices architecture
class ApiConstants {
  // ==========================================================================
  // BASE URLS
  // ==========================================================================

  /// Main API Gateway (routes to all services)
  /// API Gateway routes all requests to appropriate microservices
  /// Port 8080 - API Gateway with authentication and routing
  // For Android Emulator: use 10.0.2.2
  // For Physical Device (USB with adb reverse): use localhost
  // For Physical Device (WiFi): use your computer's local IP (e.g., 192.168.1.12)
  static const String baseUrl = 'http://localhost:8080/api/v1';  // Using ADB reverse port forwarding

  /// WebSocket URL for real-time features
  static const String websocketUrl = 'ws://10.0.2.2:8089/ws';

  // Individual Microservice URLs (use if not routing through gateway)
  static const String authServiceUrl = 'http://10.0.2.2:8081/api/v1';
  static const String userServiceUrl = 'http://10.0.2.2:8082/api/v1';
  static const String jobServiceUrl = 'http://10.0.2.2:8083/api/v1';
  static const String locationServiceUrl = 'http://10.0.2.2:8084/api/v1';
  static const String paymentServiceUrl = 'http://10.0.2.2:8085/api/v1';
  static const String notificationServiceUrl = 'http://10.0.2.2:8086/api/v1';
  static const String ratingServiceUrl = 'http://10.0.2.2:8087/api/v1';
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

  // ==========================================================================
  // AUTH ENDPOINTS (Port 8081)
  // ==========================================================================
  static const String login = '/auth/login';
  static const String signup = '/auth/register';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh-token';
  static const String verifyEmail = '/auth/verify-email';
  static const String resetPassword = '/auth/reset-password';

  // ==========================================================================
  // USER ENDPOINTS (Port 8082)
  // ==========================================================================
  static const String users = '/users';
  static const String userById = '/users/{id}';
  static const String userProfile = '/users/profile';
  static const String updateProfile = '/users/{id}';
  static const String uploadAvatar = '/users/{id}/avatar';

  // ==========================================================================
  // JOB ENDPOINTS (Port 8083)
  // ==========================================================================
  static const String jobs = '/jobs';
  static const String postJob = '/jobs';
  static const String jobById = '/jobs/{id}';
  static const String updateJob = '/jobs/{id}';
  static const String deleteJob = '/jobs/{id}';
  static const String nearbyJobs = '/jobs/nearby';
  static const String myJobs = '/jobs/my-jobs';
  static const String jobsByCategory = '/jobs/category/{category}';
  static const String jobsByStatus = '/jobs/status/{status}';

  // ==========================================================================
  // JOB BIDS (Port 8083) - NOTE: Backend uses "bids" not "offers"
  // ==========================================================================
  static const String bids = '/job-bids';
  static const String submitBid = '/job-bids';
  static const String bidById = '/job-bids/{id}';
  static const String acceptBid = '/job-bids/{id}/accept';
  static const String rejectBid = '/job-bids/{id}/reject';
  static const String withdrawBid = '/job-bids/{id}/withdraw';
  static const String bidsByJob = '/job-bids/job/{jobId}';
  static const String myBids = '/job-bids/my-bids';

  // ==========================================================================
  // AI SERVICE ENDPOINTS (Port 8088)
  // ==========================================================================
  static const String analyzeImage = '/ai/analyze-image';
  static const String analyzeVideo = '/ai/analyze-video';
  static const String analyzeDescription = '/ai/analyze-description';
  static const String categorizeJob = '/ai/categorize';

  // ==========================================================================
  // LOCATION ENDPOINTS (Port 8084)
  // ==========================================================================
  static const String updateLocation = '/location/update';
  static const String nearbyHandymen = '/location/nearby-handymen';
  static const String governorates = '/location/governorates';
  static const String cities = '/location/cities/{governorateId}';
  static const String serviceAreas = '/location/service-areas';

  // ==========================================================================
  // PAYMENT ENDPOINTS (Port 8085)
  // ==========================================================================
  static const String payments = '/payments';
  static const String createPayment = '/payments';
  static const String paymentById = '/payments/{id}';
  static const String paymentHistory = '/payments/history';
  static const String escrow = '/payments/escrow';
  static const String releaseEscrow = '/payments/escrow/{id}/release';
  static const String refundPayment = '/payments/{id}/refund';

  // ==========================================================================
  // RATING ENDPOINTS (Port 8087) - NOTE: Backend uses "ratings" not "reviews"
  // ==========================================================================
  static const String ratings = '/ratings';
  static const String submitRating = '/ratings';
  static const String ratingById = '/ratings/{id}';
  static const String ratingsByUser = '/ratings/user/{userId}';
  static const String ratingsByJob = '/ratings/job/{jobId}';
  static const String ratingStats = '/ratings/stats/{userId}';
  static const String myRatings = '/ratings/my-ratings';

  // ==========================================================================
  // NOTIFICATION ENDPOINTS (Port 8086)
  // ==========================================================================
  static const String notifications = '/notifications';
  static const String markAsRead = '/notifications/{id}/mark-read';
  static const String markAllAsRead = '/notifications/mark-all-read';
  static const String deleteNotification = '/notifications/{id}';
  static const String notificationSettings = '/notifications/settings';

  // ==========================================================================
  // MEDIA ENDPOINTS (Port 8094)
  // ==========================================================================
  static const String uploadMedia = '/media/upload';
  static const String mediaById = '/media/{id}';
  static const String deleteMedia = '/media/{id}';
  static const String myMedia = '/media/my-media';

  // ==========================================================================
  // PROFILE ENDPOINTS (Port 8097)
  // ==========================================================================
  static const String profiles = '/profiles';
  static const String profileByUserId = '/profiles/{userId}';
  static const String updateProfileDetails = '/profiles/{userId}';
  static const String addPortfolio = '/profiles/{userId}/portfolio';
  static const String addCertification = '/profiles/{userId}/certifications';
  static const String searchProfiles = '/profiles/search';
  static const String topRatedProfiles = '/profiles/top-rated';

  // ==========================================================================
  // SCHEDULE ENDPOINTS (Port 8096)
  // ==========================================================================
  static const String availability = '/schedule/availability';
  static const String setAvailability = '/schedule/availability';
  static const String appointments = '/schedule/appointments';
  static const String bookAppointment = '/schedule/appointments';
  static const String cancelAppointment = '/schedule/appointments/{id}/cancel';
  static const String myAppointments = '/schedule/appointments/my-appointments';
  static const String availableSlots = '/schedule/slots/{handymanId}';

  // ==========================================================================
  // SOCIAL FEED ENDPOINTS (Port 8089)
  // ==========================================================================
  static const String feed = '/feed';
  static const String createPost = '/feed/posts';
  static const String postById = '/feed/posts/{id}';
  static const String likePost = '/feed/posts/{id}/like';
  static const String unlikePost = '/feed/posts/{id}/unlike';
  static const String commentPost = '/feed/posts/{id}/comments';
  static const String deleteComment = '/feed/comments/{id}';

  // ==========================================================================
  // MATCHING ENDPOINTS (Port 8090)
  // ==========================================================================
  static const String matchHandymen = '/matching/find-matches';
  static const String jobMatches = '/matching/jobs/{jobId}/matches';
  static const String handymanMatches = '/matching/handymen/{handymanId}/matches';

  // ==========================================================================
  // COMPLAINT ENDPOINTS (Port 8092)
  // ==========================================================================
  static const String complaints = '/complaints';
  static const String submitComplaint = '/complaints';
  static const String complaintById = '/complaints/{id}';
  static const String addComplaintEvidence = '/complaints/{id}/evidence';
  static const String addComplaintComment = '/complaints/{id}/comments';
  static const String myComplaints = '/complaints/my-complaints';

  // ==========================================================================
  // INSURANCE & WARRANTY ENDPOINTS (Port 8095)
  // ==========================================================================
  static const String warranties = '/warranties';
  static const String warrantyById = '/warranties/{id}';
  static const String warrantyClaims = '/warranties/claims';
  static const String submitWarrantyClaim = '/warranties/claims';
  static const String insurancePolicies = '/insurance/policies';
  static const String insuranceClaims = '/insurance/claims';

  // ==========================================================================
  // ADMIN & ANALYTICS ENDPOINTS (Port 8093)
  // ==========================================================================
  static const String dashboard = '/admin/dashboard';
  static const String analytics = '/admin/analytics';
  static const String systemAlerts = '/admin/alerts';
  static const String auditLogs = '/admin/audit-logs';

  // ==========================================================================
  // CHAT ENDPOINTS (TEMPORARY - Use Social Feed Service)
  // TODO: Create dedicated Chat Service later
  // ==========================================================================
  static const String chatRooms = '/feed/chat-rooms';
  static const String chatMessages = '/feed/chat-rooms/{roomId}/messages';
  static const String sendMessage = '/feed/chat-rooms/{roomId}/messages';

  // ==========================================================================
  // HELPER METHODS
  // ==========================================================================

  /// Replace path parameters with actual values
  static String replacePathParams(String endpoint, Map<String, String> params) {
    String result = endpoint;
    params.forEach((key, value) {
      result = result.replaceAll('{$key}', value);
    });
    return result;
  }

  /// Build full URL with base URL
  static String buildUrl(String endpoint) {
    return '$baseUrl$endpoint';
  }
}
