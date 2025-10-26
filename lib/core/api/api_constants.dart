class ApiConstants {
  static const String baseUrl = 'http://localhost:8080/api';
  static const String websocketUrl = 'ws://localhost:8089'; // ADD THIS
  
  // Auth endpoints
  static const String login = '/auth/login';
  static const String signup = '/auth/signup';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh';
  
  // User endpoints
  static const String userProfile = '/users/profile';
  static const String updateProfile = '/users/profile';
  
  // Job endpoints
  static const String jobs = '/jobs';
  static const String postJob = '/jobs';
  static const String jobById = '/jobs/{id}';
  static const String nearbyJobs = '/jobs/nearby';
  
  // Offer endpoints
  static const String offers = '/offers';
  static const String submitOffer = '/offers';
  static const String acceptOffer = '/offers/{id}/accept';
  
  // AI Analysis endpoints (NEW)
  static const String analyzeImage = '/ai/analyze-image';
  static const String analyzeVideo = '/ai/analyze-video';

  // Chat endpoints
  static const String chatMessages = '/chat/messages';
  static const String sendMessage = '/chat/messages';
  static const String chatRooms = '/chat/rooms';
  
  // Payment endpoints
  static const String createPayment = '/payments';
  static const String paymentHistory = '/payments/history';
  
  // Review endpoints
  static const String reviews = '/reviews';
  static const String submitReview = '/reviews';
  
  // Media endpoints
  static const String uploadMedia = '/media/upload';
  static const String feed = '/media/feed';
  
  // Notification endpoints
  static const String notifications = '/notifications';
  static const String markAsRead = '/notifications/{id}/read';
  
  // Location endpoints
  static const String updateLocation = '/location/update';
  static const String nearbyHandymen = '/location/nearby-handymen';
}
