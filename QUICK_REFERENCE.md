# 📚 Foodash - Quick Reference

## 🎯 Common Tasks

### Run the App
```bash
flutter run
```

### Build APK
```bash
# Debug APK
flutter build apk --debug

# Release APK  
flutter build apk --release
```

### Clean Build
```bash
flutter clean
flutter pub get
flutter run
```

---

## 🔑 API Keys & Configuration

### 1. Google Maps API Key
**Location:** `android/app/src/main/AndroidManifest.xml`
```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="YOUR_KEY_HERE"/>
```
**Also update:** `lib/utils/constants.dart`

### 2. Razorpay Keys
**Location:** `lib/utils/constants.dart`
```dart
static const String razorpayKeyId = 'rzp_test_YOUR_KEY';
static const String razorpayKeySecret = 'YOUR_SECRET';
```

### 3. Firebase Config
**File needed:** `android/app/google-services.json`
Download from Firebase Console

---

## 🏗️ Architecture

### State Management: Provider
```
MultiProvider
├── CartProvider        → Cart operations
├── RestaurantProvider  → Restaurant data
└── AuthProvider        → User authentication
```

### Navigation Flow
```
SplashScreen
    ↓
LoginScreen (can skip)
    ↓
HomeScreen
    ↓
RestaurantDetailScreen
    ↓
CartScreen
    ↓
PaymentScreen
    ↓
OrderTrackingScreen
    ↓
OrderSuccessScreen
```

---

## 📱 Key Features

### Cart System
```dart
// Add to cart
cartProvider.addToCart(foodItem);

// Modify quantity
cartProvider.increaseQuantity(itemId);
cartProvider.decreaseQuantity(itemId);

// Remove item
cartProvider.removeFromCart(itemId);

// Get totals
double subtotal = cartProvider.subtotal;
double tax = cartProvider.tax;
double total = cartProvider.totalAmount;
```

### Restaurant Data
```dart
// Fetch restaurants
await restaurantProvider.fetchRestaurants();

// Search
await restaurantProvider.searchRestaurants(query);

// Get menu
await restaurantProvider.fetchMenuItems(restaurantId);

// Toggle favorite
restaurantProvider.toggleFavorite(restaurantId);
```

### Authentication
```dart
// Sign up
await authProvider.signUp(
  name: name,
  email: email,
  password: password,
);

// Login
await authProvider.signIn(
  email: email,
  password: password,
);

// Logout
await authProvider.signOut();
```

---

## 🎨 Theme Customization

### Colors
**File:** `lib/utils/constants.dart`
```dart
class AppColors {
  static const Color primary = Color(0xFFFF6B35);
  static const Color secondary = Color(0xFFF7931E);
  static const Color accent = Color(0xFFFFD23F);
}
```

### Typography
Uses **Google Fonts - Poppins** throughout the app

### Spacing
```dart
AppStyles.padding           // 16.0
AppStyles.smallPadding      // 8.0
AppStyles.largePadding      // 24.0
AppStyles.borderRadius      // 12.0
```

---

## 🔧 Debugging

### Enable Logs
```dart
debugPrint('Your message here');
```

### Check Provider State
```dart
print('Cart items: ${cartProvider.items.length}');
print('Total: ${cartProvider.totalAmount}');
```

### Firebase Errors
```bash
# Check google-services.json
ls android/app/google-services.json

# Verify package name
grep applicationId android/app/build.gradle
# Should output: com.example.foodash
```

### Payment Issues
```dart
// Test mode check
print('Razorpay Key: ${AppConstants.razorpayKeyId}');
// Should start with: rzp_test_
```

---

## 📦 Dependencies

### Core
- `provider` - State management
- `google_fonts` - Typography
- `cached_network_image` - Image loading

### Firebase
- `firebase_core` - Firebase SDK
- `firebase_auth` - Authentication
- `firebase_messaging` - Push notifications
- `flutter_local_notifications` - Local notifications

### Location
- `google_maps_flutter` - Maps
- `geolocator` - GPS location
- `geocoding` - Address lookup

### Payment
- `razorpay_flutter` - Payment gateway

### UI
- `shimmer` - Loading animations
- `flutter_rating_bar` - Star ratings
- `lottie` - Animations

---

## 🧪 Testing

### Test Login
**Without Firebase:** Click "Skip for now"
**With Firebase:** Create test account

### Test Payment (Razorpay Test Mode)
```
Card: 4111 1111 1111 1111
CVV: 123
Expiry: 12/25
```

### Test Data
Dummy restaurants and menu items are in:
`lib/services/api_service.dart` → `_getDummyRestaurants()`

---

## 📊 App Stats

- **Screens:** 10
- **Models:** 5
- **Services:** 5
- **Providers:** 3
- **Widgets:** 4+
- **Lines of Code:** ~4000+
- **Features:** 15+

---

## 🚀 Deployment Checklist

### Before Release
- [ ] Update app name
- [ ] Change app icon
- [ ] Configure Firebase (production)
- [ ] Add real API endpoints
- [ ] Test all payment flows
- [ ] Add privacy policy
- [ ] Configure signing key
- [ ] Test on multiple devices
- [ ] Remove debug logs
- [ ] Optimize images

### Build Commands
```bash
# Increase version
# Edit pubspec.yaml: version: 1.0.1+2

# Build release APK
flutter build apk --release --split-per-abi

# Build App Bundle (for Play Store)
flutter build appbundle --release
```

---

## 💡 Tips & Tricks

### Faster Development
```bash
# Hot reload (r)
# Hot restart (R)
# Run on specific device
flutter run -d device_id
```

### Check Performance
```bash
# Build performance profile
flutter build apk --profile
flutter run --profile
```

### VS Code Shortcuts
- `Ctrl + Space` - Autocomplete
- `F12` - Go to definition
- `Shift + Alt + F` - Format code
- `Ctrl + .` - Quick fix

---

## 📞 Quick Links

- [Flutter Docs](https://docs.flutter.dev/)
- [Provider Package](https://pub.dev/packages/provider)
- [Firebase Console](https://console.firebase.google.com/)
- [Google Cloud Console](https://console.cloud.google.com/)
- [Razorpay Dashboard](https://dashboard.razorpay.com/)

---

## ⚡ Performance Tips

1. Use `const` constructors where possible
2. Avoid rebuilding entire screens
3. Use `ListView.builder` for long lists
4. Cache network images
5. Lazy load data
6. Optimize image sizes

---

**Happy Coding! 🎉**
