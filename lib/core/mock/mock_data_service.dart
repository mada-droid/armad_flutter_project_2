import '../../features/auth/domain/entities/user.dart';
import '../../features/job/domain/entities/job.dart';
import '../../features/job/domain/entities/offer.dart';
import '../../features/chat/domain/entities/chat_room.dart';
import '../../features/chat/domain/entities/message.dart';
import '../../features/user/domain/entities/user_profile.dart';
import '../../features/notification/domain/entities/notification.dart';
import '../../features/review/domain/entities/review.dart';

class MockDataService {
  // Mock Users
  static final List<Map<String, dynamic>> mockUsers = [
    {
      'id': 'user1',
      'email': 'client@sani3y.com',
      'password': 'password123',
      'name': 'John Client',
      'userType': 'client',
      'phoneNumber': '+1234567890',
      'profileImageUrl': null,
    },
    {
      'id': 'user2',
      'email': 'handyman@sani3y.com',
      'password': 'password123',
      'name': 'Mike Handyman',
      'userType': 'handyman',
      'phoneNumber': '+1234567891',
      'profileImageUrl': null,
      'rating': 4.8,
      'completedJobs': 127,
      'skills': ['Plumbing', 'Electrical', 'HVAC'],
      'certifications': ['Licensed Plumber', 'Certified Electrician'],
      'yearsOfExperience': 8,
      'isVerified': true,
    },
    {
      'id': 'user3',
      'email': 'handyman2@sani3y.com',
      'password': 'password123',
      'name': 'Sarah Expert',
      'userType': 'handyman',
      'phoneNumber': '+1234567892',
      'profileImageUrl': null,
      'rating': 4.9,
      'completedJobs': 203,
      'skills': ['Carpentry', 'Painting', 'Flooring'],
      'certifications': ['Master Carpenter'],
      'yearsOfExperience': 12,
      'isVerified': true,
    },
  ];

  // Mock Jobs
  static final List<Map<String, dynamic>> mockJobs = [
    {
      'id': 'job1',
      'userId': 'user1',
      'title': 'Fix Leaking Kitchen Faucet',
      'description': 'Kitchen faucet has been leaking for a few days. Need urgent repair.',
      'category': 'Plumbing',
      'initialPrice': 75.0,
      'status': 'auction',
      'createdAt': DateTime.now().subtract(const Duration(hours: 2)).toIso8601String(),
      'location': 'Parma, Emilia-Romagna, IT',
      'images': [],
    },
    {
      'id': 'job2',
      'userId': 'user1',
      'title': 'AC Unit Not Cooling',
      'description': 'Air conditioning unit stopped cooling properly. Making strange noises.',
      'category': 'HVAC',
      'initialPrice': 150.0,
      'status': 'pending',
      'createdAt': DateTime.now().subtract(const Duration(hours: 5)).toIso8601String(),
      'location': 'Parma, Emilia-Romagna, IT',
      'images': [],
    },
  ];

  // Mock Offers
  static final List<Map<String, dynamic>> mockOffers = [
    {
      'id': 'offer1',
      'jobId': 'job1',
      'handymanId': 'user2',
      'handymanName': 'Mike Handyman',
      'handymanImage': null,
      'proposedPrice': 85.0,
      'message': 'I have 8 years experience in plumbing. Can start tomorrow.',
      'status': 'pending',
      'createdAt': DateTime.now().subtract(const Duration(hours: 1)).toIso8601String(),
      'rating': 4.8,
      'completedJobs': 127,
    },
    {
      'id': 'offer2',
      'jobId': 'job1',
      'handymanId': 'user3',
      'handymanName': 'Sarah Expert',
      'handymanImage': null,
      'proposedPrice': 75.0,
      'message': 'I can fix this today. Have all necessary tools.',
      'status': 'pending',
      'createdAt': DateTime.now().subtract(const Duration(minutes: 30)).toIso8601String(),
      'rating': 4.9,
      'completedJobs': 203,
    },
  ];

  // Mock Chat Rooms
  static final List<Map<String, dynamic>> mockChatRooms = [
    {
      'id': 'chat1',
      'jobId': 'job1',
      'clientId': 'user1',
      'handymanId': 'user2',
      'clientName': 'John Client',
      'handymanName': 'Mike Handyman',
      'clientImage': null,
      'handymanImage': null,
      'lastMessage': {
        'content': 'When can you start?',
        'timestamp': DateTime.now().subtract(const Duration(minutes: 10)).toIso8601String(),
      },
      'unreadCount': 2,
      'createdAt': DateTime.now().subtract(const Duration(hours: 1)).toIso8601String(),
      'updatedAt': DateTime.now().subtract(const Duration(minutes: 10)).toIso8601String(),
    },
  ];

  // Mock Messages
  static final List<Map<String, dynamic>> mockMessages = [
    {
      'id': 'msg1',
      'chatRoomId': 'chat1',
      'senderId': 'user2',
      'senderName': 'Mike Handyman',
      'senderImage': '',
      'receiverId': 'user1',
      'content': 'Hi! I saw your job posting. I can help you with that.',
      'type': 'text',
      'timestamp': DateTime.now().subtract(const Duration(hours: 1)).toIso8601String(),
      'isRead': true,
    },
    {
      'id': 'msg2',
      'chatRoomId': 'chat1',
      'senderId': 'user1',
      'senderName': 'John Client',
      'senderImage': '',
      'receiverId': 'user2',
      'content': 'Great! When can you start?',
      'type': 'text',
      'timestamp': DateTime.now().subtract(const Duration(minutes: 10)).toIso8601String(),
      'isRead': false,
    },
  ];

  // Mock Notifications
  static final List<Map<String, dynamic>> mockNotifications = [
    {
      'id': 'notif1',
      'userId': 'user1',
      'title': 'New Offer Received',
      'body': 'Mike Handyman submitted an offer for your job',
      'type': 'offerReceived',
      'data': {'jobId': 'job1', 'offerId': 'offer1'},
      'isRead': false,
      'createdAt': DateTime.now().subtract(const Duration(hours: 1)).toIso8601String(),
    },
    {
      'id': 'notif2',
      'userId': 'user1',
      'title': 'New Message',
      'body': 'You have a new message from Mike Handyman',
      'type': 'newMessage',
      'data': {'chatRoomId': 'chat1'},
      'isRead': false,
      'createdAt': DateTime.now().subtract(const Duration(minutes: 10)).toIso8601String(),
    },
  ];

  // Mock Reviews
  static final List<Map<String, dynamic>> mockReviews = [
    {
      'id': 'review1',
      'jobId': 'job3',
      'reviewerId': 'user1',
      'reviewerName': 'John Client',
      'reviewerImage': null,
      'reviewedId': 'user2',
      'reviewedName': 'Mike Handyman',
      'rating': 5.0,
      'comment': 'Excellent work! Very professional and on time.',
      'categoryRatings': {
        'Punctuality': 5.0,
        'Quality': 5.0,
        'Communication': 4.5,
        'Value': 5.0,
      },
      'createdAt': DateTime.now().subtract(const Duration(days: 5)).toIso8601String(),
    },
  ];

  // Helper Methods
  static Map<String, dynamic>? findUser(String email, String password) {
    try {
      return mockUsers.firstWhere(
        (user) => user['email'] == email && user['password'] == password,
      );
    } catch (e) {
      return null;
    }
  }

  static Map<String, dynamic>? getUserById(String id) {
    try {
      return mockUsers.firstWhere((user) => user['id'] == id);
    } catch (e) {
      return null;
    }
  }

  static List<Map<String, dynamic>> getJobsByStatus(String? status) {
    if (status == null) return mockJobs;
    return mockJobs.where((job) => job['status'] == status).toList();
  }

  static List<Map<String, dynamic>> getOffersByJobId(String jobId) {
    return mockOffers.where((offer) => offer['jobId'] == jobId).toList();
  }

  static List<Map<String, dynamic>> getChatRoomsByUserId(String userId) {
    return mockChatRooms.where(
      (room) => room['clientId'] == userId || room['handymanId'] == userId,
    ).toList();
  }

  static List<Map<String, dynamic>> getMessagesByChatRoomId(String chatRoomId) {
    return mockMessages.where((msg) => msg['chatRoomId'] == chatRoomId).toList();
  }

  static List<Map<String, dynamic>> getNotificationsByUserId(String userId) {
    return mockNotifications.where((notif) => notif['userId'] == userId).toList();
  }

  static List<Map<String, dynamic>> getReviewsByUserId(String userId) {
    return mockReviews.where((review) => review['reviewedId'] == userId).toList();
  }
}