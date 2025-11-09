# API Endpoint Mapping: Flutter → Backend Services

This document maps Flutter app's expected API endpoints to your actual backend microservices.

---

## 🔑 Authentication Service (Port 8081)

| Flutter Endpoint | Backend Endpoint | Method | Notes |
|------------------|------------------|--------|-------|
| `/auth/login` | `/auth/login` | POST | ✅ Direct match |
| `/auth/signup` | `/auth/register` | POST | ⚠️ Different path |
| `/auth/logout` | `/auth/logout` | POST | ✅ Direct match |
| `/auth/refresh` | `/auth/refresh-token` | POST | ⚠️ Check implementation |

### Flutter Login Request:
```json
{
  "email": "user@example.com",
  "password": "password123"
}
```

### Backend Response:
```json
{
  "token": "eyJhbGc...",
  "refreshToken": "refresh...",
  "user": {
    "id": "uuid",
    "email": "user@example.com",
    "firstName": "John",
    "lastName": "Doe",
    "role": "CLIENT"
  }
}
```

---

## 👤 User Service (Port 8082)

| Flutter Endpoint | Backend Endpoint | Method | Notes |
|------------------|------------------|--------|-------|
| `/users/profile` | `/users/{id}` | GET | Use logged-in user ID |
| `/users/profile` | `/users/{id}` | PUT | Update profile |

### Flutter expects:
```json
{
  "id": "uuid",
  "email": "string",
  "name": "Full Name",
  "phoneNumber": "string",
  "userType": "client",
  "profileImageUrl": "string"
}
```

### Backend returns:
```json
{
  "id": "uuid",
  "email": "string",
  "firstName": "John",
  "lastName": "Doe",
  "phoneNumber": "string",
  "role": "CLIENT",
  "profileImageUrl": "string"
}
```

**Mapping needed**: Combine `firstName + lastName` → `name`, map `role` → `userType`

---

## 💼 Job Service (Port 8083)

| Flutter Endpoint | Backend Endpoint | Method | Notes |
|------------------|------------------|--------|-------|
| `/jobs` | `/jobs` | GET | ✅ List all jobs |
| `/jobs` | `/jobs` | POST | ✅ Create job |
| `/jobs/{id}` | `/jobs/{id}` | GET | ✅ Get job details |
| `/jobs/{id}` | `/jobs/{id}` | PUT | ✅ Update job |
| `/jobs/nearby` | `/jobs/nearby` | GET | ✅ Location-based |

### Flutter POST /jobs:
```json
{
  "title": "Fix leaking pipe",
  "description": "Kitchen sink pipe is leaking",
  "initialPrice": 150.00,
  "category": "Plumbing",
  "scheduledDate": "2025-11-06T10:00:00",
  "images": ["url1", "url2"],
  "location": "Cairo, Egypt"
}
```

### Backend expects:
```json
{
  "clientId": "uuid",
  "title": "Fix leaking pipe",
  "description": "Kitchen sink pipe is leaking",
  "budgetMin": 100.00,
  "budgetMax": 200.00,
  "category": "PLUMBING",
  "scheduledStart": "2025-11-06T10:00:00",
  "city": "Cairo",
  "governorate": "Cairo",
  "images": ["url1", "url2"]
}
```

**Mapping needed**:
- `initialPrice` → use as `budgetMax`
- Calculate `budgetMin` (e.g., 80% of max)
- Parse `location` string into `city` and `governorate`
- Uppercase category

---

## 💰 Job Bids (Port 8083)

| Flutter Endpoint | Backend Endpoint | Method | Notes |
|------------------|------------------|--------|-------|
| `/offers` | `/job-bids` | GET | ⚠️ Different path! |
| `/offers` | `/job-bids` | POST | ⚠️ Submit bid |
| `/offers/{id}/accept` | `/job-bids/{id}/accept` | POST | ⚠️ Accept bid |

**CRITICAL**: Flutter calls them "offers", backend calls them "bids"

### Flutter Submit Offer:
```json
{
  "jobId": "uuid",
  "proposedPrice": 120.00,
  "message": "I can do this job"
}
```

### Backend expects (Submit Bid):
```json
{
  "jobId": "uuid",
  "handymanId": "uuid",
  "bidAmount": 120.00,
  "message": "I can do this job",
  "estimatedDuration": 2
}
```

**Update Flutter model**: Rename `OfferModel` → `BidModel`

---

## 🤖 AI Service (Port 8088)

| Flutter Endpoint | Backend Endpoint | Method | Notes |
|------------------|------------------|--------|-------|
| `/ai/analyze-image` | `/ai/analyze-image` | POST | ✅ Upload image for analysis |
| `/ai/analyze-video` | `/ai/analyze-video` | POST | ⚠️ Check if implemented |

### Flutter Request (Multipart):
```
POST /ai/analyze-image
Content-Type: multipart/form-data

image: [binary file]
```

### Backend Response:
```json
{
  "detectedObjects": [
    {
      "label": "pipe",
      "confidence": 0.95,
      "boundingBox": {...}
    }
  ],
  "suggestedCategory": "PLUMBING",
  "suggestedDescription": "Detected broken pipe in image",
  "severity": "HIGH"
}
```

---

## 📍 Location Service (Port 8084)

| Flutter Endpoint | Backend Endpoint | Method | Notes |
|------------------|------------------|--------|-------|
| `/location/update` | `/location/update` | POST | Update user location |
| `/location/nearby-handymen` | `/location/nearby-handymen` | GET | ✅ Search nearby |

### Flutter Request:
```json
GET /location/nearby-handymen?latitude=30.0444&longitude=31.2357&radius=10&skills=plumbing
```

### Backend Response:
```json
[
  {
    "id": "uuid",
    "name": "Ahmed Hassan",
    "profileImage": "url",
    "rating": 4.8,
    "completedJobs": 45,
    "distance": 2.5,
    "latitude": 30.0450,
    "longitude": 31.2360,
    "skills": ["plumbing", "electrical"]
  }
]
```

---

## 💳 Payment Service (Port 8085)

| Flutter Endpoint | Backend Endpoint | Method | Notes |
|------------------|------------------|--------|-------|
| `/payments` | `/payments` | POST | Create payment |
| `/payments/history` | `/payments/history` | GET | Get user payments |

### Flutter Request:
```json
{
  "jobId": "uuid",
  "amount": 150.00,
  "paymentMethod": "credit_card"
}
```

### Backend expects:
```json
{
  "jobId": "uuid",
  "payerId": "uuid",
  "payeeId": "uuid",
  "amount": 150.00,
  "currency": "EGP",
  "paymentMethod": "CREDIT_CARD"
}
```

---

## ⭐ Rating Service (Port 8087)

| Flutter Endpoint | Backend Endpoint | Method | Notes |
|------------------|------------------|--------|-------|
| `/reviews` | `/ratings` | GET | ⚠️ Different path! |
| `/reviews` | `/ratings` | POST | ⚠️ Submit rating |

**CRITICAL**: Flutter calls them "reviews", backend calls them "ratings"

### Flutter Submit Review:
```json
{
  "jobId": "uuid",
  "reviewedId": "uuid",
  "rating": 4.5,
  "comment": "Great work!",
  "categories": {
    "quality": 5.0,
    "communication": 4.5,
    "professionalism": 4.0,
    "timeliness": 5.0
  }
}
```

### Backend expects:
```json
{
  "jobId": "uuid",
  "reviewerId": "uuid",
  "revieweeId": "uuid",
  "reviewerType": "CLIENT",
  "overallRating": 4.5,
  "qualityRating": 5.0,
  "communicationRating": 4.5,
  "professionalismRating": 4.0,
  "timelinessRating": 5.0,
  "comment": "Great work!"
}
```

**Mapping needed**: Map field names + add `reviewerType`

---

## 🔔 Notification Service (Port 8086)

| Flutter Endpoint | Backend Endpoint | Method | Notes |
|------------------|------------------|--------|-------|
| `/notifications` | `/notifications` | GET | ✅ List notifications |
| `/notifications/{id}/read` | `/notifications/{id}/mark-read` | POST | ⚠️ Check path |

### Backend Response:
```json
[
  {
    "id": "uuid",
    "userId": "uuid",
    "type": "NEW_BID",
    "title": "New bid received",
    "message": "Ahmed submitted a bid on your job",
    "data": {
      "jobId": "uuid",
      "bidId": "uuid"
    },
    "isRead": false,
    "createdAt": "2025-11-05T14:30:00"
  }
]
```

---

## 📷 Media Service (Port 8094)

| Flutter Endpoint | Backend Endpoint | Method | Notes |
|------------------|------------------|--------|-------|
| `/media/upload` | `/media/upload` | POST | ✅ Upload files |
| `/media/feed` | `/media/feed` | GET | ⚠️ Or use Social Feed? |

### Flutter Upload (Multipart):
```
POST /media/upload
Content-Type: multipart/form-data

file: [binary]
entityType: "JOB"
entityId: "uuid"
```

### Backend Response:
```json
{
  "id": "uuid",
  "url": "https://storage.../file.jpg",
  "fileName": "file.jpg",
  "fileType": "image/jpeg",
  "fileSize": 245678,
  "createdAt": "2025-11-05T14:30:00"
}
```

---

## 👨‍🔧 Profile Service (Port 8097)

| Flutter Endpoint | Backend Endpoint | Method | Notes |
|------------------|------------------|--------|-------|
| `/profile` | `/profiles/{userId}` | GET | ⚠️ Different path! |
| `/profile` | `/profiles/{userId}` | PUT | Update profile |
| `/portfolio` | `/profiles/{userId}/portfolio` | POST | Add portfolio item |

### Backend Response (Handyman Profile):
```json
{
  "userId": "uuid",
  "bio": "Experienced plumber with 10 years...",
  "skills": ["plumbing", "electrical"],
  "portfolio": [
    {
      "title": "Kitchen Renovation",
      "description": "Complete kitchen remodel",
      "images": ["url1", "url2"],
      "completedDate": "2025-10-15"
    }
  ],
  "certifications": [
    {
      "name": "Licensed Plumber",
      "issuer": "Egypt Plumbing Association",
      "issueDate": "2020-01-15"
    }
  ],
  "averageRating": 4.8,
  "totalReviews": 45,
  "completedJobs": 120,
  "profileCompleteness": 85,
  "isVerified": true
}
```

---

## 📅 Schedule Service (Port 8096)

| Flutter Endpoint | Backend Endpoint | Method | Notes |
|------------------|------------------|--------|-------|
| `/schedule/appointments` | `/schedule/appointments` | GET | ✅ List appointments |
| `/schedule/appointments` | `/schedule/appointments` | POST | ✅ Book appointment |
| `/schedule/availability` | `/schedule/availability` | GET | Get handyman availability |

### Flutter Book Appointment:
```json
{
  "jobId": "uuid",
  "handymanId": "uuid",
  "scheduledStart": "2025-11-06T10:00:00",
  "scheduledEnd": "2025-11-06T12:00:00",
  "type": "JOB_EXECUTION"
}
```

### Backend expects same fields + clientId

---

## 🆘 Complaint Service (Port 8092)

| Flutter Endpoint | Backend Endpoint | Method | Notes |
|------------------|------------------|--------|-------|
| `/complaints` | `/complaints` | GET | ✅ List complaints |
| `/complaints` | `/complaints` | POST | ✅ Submit complaint |

### Flutter Submit Complaint:
```json
{
  "jobId": "uuid",
  "respondentId": "uuid",
  "complaintType": "QUALITY_OF_WORK",
  "title": "Poor quality work",
  "description": "Job was not completed properly",
  "evidence": ["image_url1", "image_url2"]
}
```

---

## 🔄 Data Model Mapping Summary

### User Entity
- Backend `firstName + lastName` → Flutter `name`
- Backend `role` (ENUM) → Flutter `userType` (lowercase)

### Job Entity
- Flutter `initialPrice` → Backend `budgetMax`
- Flutter `location` (string) → Backend `city + governorate` (separate)
- Flutter `status` (lowercase) → Backend `status` (UPPERCASE)

### Offer/Bid Entity
- Flutter uses "Offer" → Backend uses "Bid"
- Flutter `proposedPrice` → Backend `bidAmount`

### Review/Rating Entity
- Flutter uses "Review" → Backend uses "Rating"
- Flutter `reviewedId` → Backend `revieweeId`
- Add `reviewerType` field for backend

---

## 🚀 Quick Integration Checklist

For each feature, update:

1. **API endpoint path** in `api_constants.dart`
2. **Model JSON mapping** in `*_model.dart` files
3. **Datasource implementation** (disable mock data)
4. **Test with real backend**

---

## 🔧 Code Generator Commands

After updating models:

```bash
cd armad_flutter_app

# Generate code for updated models
flutter pub run build_runner build --delete-conflicting-outputs

# Or watch for changes
flutter pub run build_runner watch
```

---

## 📝 Common Mapping Patterns

### DateTime Handling
```dart
// Flutter → Backend (ISO 8601)
DateTime.now().toIso8601String()
// "2025-11-05T14:30:00.000Z"

// Backend → Flutter
DateTime.parse(json['createdAt'])
```

### Enum Mapping
```dart
// Uppercase for backend
String toBackendEnum(UserType type) {
  return type.name.toUpperCase(); // "client" → "CLIENT"
}

// Lowercase for Flutter
UserType fromBackendEnum(String role) {
  switch (role.toLowerCase()) {
    case 'client': return UserType.client;
    case 'handyman': return UserType.handyman;
    default: return UserType.client;
  }
}
```

### Money/Currency
```dart
// Always use double for amounts
double amount = json['budgetMax']?.toDouble() ?? 0.0;

// Always send as number (not string)
'budgetMax': amount
```

---

## 🎯 Priority Endpoints

**Start with these** (most critical for MVP):

1. ✅ `/auth/login` - Authentication
2. ✅ `/jobs` (GET/POST) - Core functionality
3. ✅ `/job-bids` - Bidding system
4. ✅ `/profiles/{userId}` - User profiles
5. ✅ `/ratings` - Review system
6. ✅ `/payments` - Payment processing
7. ✅ `/notifications` - Real-time updates

**Add later** (nice-to-have):
- AI image analysis
- Social feed
- Matching algorithm
- Schedule/appointments
- Complaints

---

## 🐛 Testing Endpoints

Use these curl commands to test backend:

```bash
# 1. Login
curl -X POST http://localhost:8081/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@example.com","password":"password123"}'

# 2. Get jobs (with auth token)
curl -X GET http://localhost:8083/api/v1/jobs \
  -H "Authorization: Bearer YOUR_TOKEN"

# 3. Submit bid
curl -X POST http://localhost:8083/api/v1/job-bids \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"jobId":"uuid","bidAmount":150.00,"message":"I can help"}'
```

---

## 📚 References

- **Flutter App**: `armad_flutter_app/lib/core/api/api_constants.dart`
- **Backend Services**: Individual service ports 8081-8097
- **Database Docs**: `infrastructure/database/SERVICE_CONNECTION_CONFIG.md`
- **Integration Guide**: `armad_flutter_app/INTEGRATION_PLAN.md`

---

**Last Updated**: November 2025
