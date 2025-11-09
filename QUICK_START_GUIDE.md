# 🚀 Quick Start Guide - Backend Integration

**Goal**: Connect your Flutter app to 17 microservices with ZERO lag

---

## ⚡ CRITICAL: Performance-First Setup (Do This First!)

### Step 1: Optimize Images (2 minutes)

Your exterior/interior transitions will lag if images are too large.

```bash
# Check current image sizes
cd assets/images
ls -lh exterior.png interior.png

# Target: Both images should be <500KB each
# If larger, resize using ImageMagick or online tool
```

**Online tool**: https://tinypng.com (drag and drop, download optimized)

---

### Step 2: Add Critical Dependencies (3 minutes)

```bash
cd armad_flutter_app
```

**Edit `pubspec.yaml`**, add these lines:

```yaml
dependencies:
  # ... existing dependencies ...

  # NEW: Performance essentials
  dio_cache_interceptor: ^3.5.0
  dio_cache_interceptor_hive_store: ^3.2.2
  connectivity_plus: ^5.0.2

flutter pub get
```

---

### Step 3: Pre-cache Images in Home Page (5 minutes)

**File**: `lib/features/home/presentation/pages/home_page.dart`

**Find** `initState()` method (around line 21), **add** this code:

```dart
@override
void initState() {
  super.initState();

  // 🚀 PERFORMANCE: Pre-cache images for instant transitions
  precacheImage(const AssetImage('assets/images/exterior.png'), context);
  precacheImage(const AssetImage('assets/images/interior.png'), context);

  _controller = AnimationController(
    duration: const Duration(milliseconds: 1200),
    vsync: this,
  );
  // ... rest of code
}
```

**That's it!** Your transitions will now be butter smooth.

---

## 🔌 Backend Connection (Main Task)

### Step 4: Update API URLs (10 minutes)

**File**: `lib/core/api/api_constants.dart`

**Replace EVERYTHING** with this:

```dart
class ApiConstants {
  // Main Gateway (or use individual service URLs below)
  static const String baseUrl = 'http://localhost:8080/api/v1';

  // Individual Microservices (if not using gateway)
  static const String authService = 'http://localhost:8081/api/v1';
  static const String jobService = 'http://localhost:8083/api/v1';
  static const String locationService = 'http://localhost:8084/api/v1';
  static const String paymentService = 'http://localhost:8085/api/v1';
  static const String notificationService = 'http://localhost:8086/api/v1';
  static const String ratingService = 'http://localhost:8087/api/v1';
  static const String aiService = 'http://localhost:8088/api/v1';
  static const String mediaService = 'http://localhost:8094/api/v1';
  static const String profileService = 'http://localhost:8097/api/v1';
  static const String scheduleService = 'http://localhost:8096/api/v1';

  // Auth endpoints
  static const String login = '/auth/login';
  static const String signup = '/auth/register';
  static const String logout = '/auth/logout';

  // Job endpoints
  static const String jobs = '/jobs';
  static const String postJob = '/jobs';
  static const String jobById = '/jobs';

  // Job Bids (your backend uses /job-bids not /offers)
  static const String submitBid = '/job-bids';
  static const String acceptBid = '/job-bids';

  // AI endpoints
  static const String analyzeImage = '/ai/analyze-image';

  // User/Profile endpoints
  static const String userProfile = '/users';
  static const String profiles = '/profiles';

  // Payment endpoints
  static const String createPayment = '/payments';

  // Rating endpoints (your backend uses /ratings not /reviews)
  static const String ratings = '/ratings';
  static const String submitRating = '/ratings';

  // Notification endpoints
  static const String notifications = '/notifications';

  // Location endpoints
  static const String nearbyHandymen = '/location/nearby-handymen';

  // Media endpoints
  static const String uploadMedia = '/media/upload';

  // Schedule endpoints
  static const String appointments = '/schedule/appointments';
}
```

---

### Step 5: Disable Mock Data (5 minutes)

**Find and update these files** (change `true` to `false`):

1. **File**: `lib/features/auth/data/datasources/auth_remote_datasource.dart`
   ```dart
   final bool useMockData = false; // Was: true
   ```

2. **File**: `lib/features/job/data/datasources/job_remote_datasource.dart`
   ```dart
   final bool useMockData = false; // Was: true
   ```

3. **File**: `lib/features/user/data/datasources/user_remote_datasource.dart`
   ```dart
   final bool useMockData = false; // Was: true
   ```

4. **File**: `lib/features/chat/data/datasources/chat_remote_datasource.dart`
   ```dart
   final bool useMockData = false; // Was: true
   ```

5. **File**: `lib/features/notification/data/datasources/notification_remote_datasource.dart`
   ```dart
   final bool useMockData = false; // Was: true
   ```

6. **File**: `lib/features/location/data/datasources/location_remote_datasource.dart`
   ```dart
   final bool useMockData = false; // Was: true
   ```

7. **File**: `lib/features/review/data/datasources/review_remote_datasource.dart`
   ```dart
   final bool useMockData = false; // Was: true
   ```

---

### Step 6: Start Backend Services (2 minutes)

```bash
# Open new terminal
cd C:\Users\Mada\handyman-marketplace\infrastructure\database
docker-compose up -d

# Verify databases are running
docker-compose ps

# All containers should show "healthy" status
```

**Start your microservices** (if not already running):
- Auth Service (8081)
- Job Service (8083)
- User Service (8082)
- Location Service (8084)
- Payment Service (8085)
- Notification Service (8086)
- Rating Service (8087)
- AI Service (8088)
- Media Service (8094)
- Profile Service (8097)

---

### Step 7: Test Backend Connection (3 minutes)

```bash
# Test Auth Service
curl http://localhost:8081/actuator/health

# Test Job Service
curl http://localhost:8083/actuator/health

# All should return: {"status":"UP"}
```

---

### Step 8: Run Flutter App (1 minute)

```bash
cd armad_flutter_app
flutter run
```

**Test the flow**:
1. Click "Outdoor" button → Should see exterior view
2. Click "Indoor" button → Should smoothly wipe to interior view
3. Click "Post Job" → Try creating a job
4. Check if it connects to backend (watch console logs)

---

## 🎨 Your Exterior/Interior Animation

**Already implemented!** Here's what you have:

### Current Features:
- ✅ `exterior.png` and `interior.png` images ready
- ✅ Smooth 1.2-second wipe transition
- ✅ Toggle buttons (Outdoor/Indoor)
- ✅ Glass button styling
- ✅ Gradient backgrounds

### Location:
- **Home Page**: `lib/features/home/presentation/pages/home_page.dart`
- **Wipe Clipper**: `lib/core/widgets/wipe_clipper.dart`
- **Glass Buttons**: `lib/core/widgets/glass_button.dart`
- **Views**:
  - `lib/features/home/presentation/widgets/exterior_view.dart`
  - `lib/features/home/presentation/widgets/interior_view.dart`

### How It Works:
1. User clicks "Indoor" button
2. `_controller.forward()` starts animation
3. `WipeClipper` progressively reveals interior image (left to right)
4. Takes 1.2 seconds with cubic easing
5. Background gradient changes from sky blue to warm interior colors

**No changes needed!** Just optimize images (Step 1) for best performance.

---

## 🐛 Troubleshooting

### Problem: "Connection refused" errors

**Solution**: Check if backend services are running
```bash
curl http://localhost:8081/actuator/health
```

If not working:
1. Start databases: `docker-compose up -d`
2. Start each service individually
3. Check service logs for errors

---

### Problem: Images take time to load

**Solution**: Images too large
1. Check size: `ls -lh assets/images/exterior.png`
2. Should be <500KB
3. Compress at https://tinypng.com
4. Replace original files

---

### Problem: Lag during transition

**Solution**: Phone/emulator too slow or images not cached

**Try**:
```dart
// Add to initState in home_page.dart
await Future.wait([
  precacheImage(AssetImage('assets/images/exterior.png'), context),
  precacheImage(AssetImage('assets/images/interior.png'), context),
]);
```

---

### Problem: "useMockData not found"

**Solution**: Variable might be named differently

**Search in file**:
```dart
// Look for:
bool _useMockData = true;
// or
static const useMockData = true;

// Change to false
```

---

## 📊 Performance Monitoring

### Enable FPS Counter (Debug Only)

**File**: `lib/app/app.dart`

```dart
MaterialApp(
  showPerformanceOverlay: true, // Shows FPS
  // ... rest of code
)
```

**Target**: Green bar (60 FPS) during transition

---

### Check Frame Times

**In VSCode/Android Studio**:
1. Run app with `flutter run --profile`
2. Open DevTools
3. Go to Performance tab
4. Record during transition
5. Check for red bars (frame drops)

**Target**: No red bars during animation

---

## ✅ Success Checklist

After completing all steps, verify:

- [ ] Images optimized (<500KB each)
- [ ] Dependencies installed (`flutter pub get`)
- [ ] Images pre-cached in home page
- [ ] API URLs updated to backend services
- [ ] Mock data disabled (all `useMockData = false`)
- [ ] Databases running (`docker-compose ps`)
- [ ] Backend services responding (`curl health checks`)
- [ ] App runs without errors (`flutter run`)
- [ ] Exterior/Interior transition smooth (60 FPS)
- [ ] Login works with real backend
- [ ] Job posting connects to backend

---

## 🎯 What You Get

After integration:
- ✅ Beautiful exterior/interior animation (already done!)
- ✅ Connected to 17 microservices
- ✅ Real-time data from PostgreSQL/MongoDB
- ✅ AI-powered job analysis
- ✅ Location-based handyman search
- ✅ Payment processing
- ✅ Push notifications
- ✅ Smooth 60 FPS performance

---

## 📚 Next Steps

After basic integration works:

1. **Test all features** (login, post job, chat, etc.)
2. **Add error handling** for offline scenarios
3. **Implement retry logic** for failed requests
4. **Add loading indicators** for better UX
5. **Test on real device** (not just emulator)
6. **Profile performance** with DevTools
7. **Fix any lag** using Performance Overlay

---

## 🆘 Need Help?

**Common Issues**:
- Backend not responding → Check service logs
- Images not loading → Check file paths
- Transition laggy → Optimize images
- API errors → Check endpoint mapping

**Full Documentation**: See `INTEGRATION_PLAN.md` for detailed technical guide

---

## ⏱️ Time Estimate

- **Quick Setup** (Steps 1-3): 10 minutes
- **Backend Connection** (Steps 4-8): 25 minutes
- **Testing & Fixes**: 30 minutes

**Total**: ~1 hour to get everything running

---

**Good luck!** 🚀
