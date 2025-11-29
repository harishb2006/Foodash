# Foodash - Food Delivery App 🍔

A complete food delivery platform built with Flutter, featuring restaurant listings, menu browsing, cart management, payment integration, real-time order tracking, and push notifications.

## ✨ Features

- 🏠 **Home Screen** - Browse restaurants with search and filtering
- 🍽️ **Restaurant Details** - View menus with categories
- 🛒 **Cart Management** - Add, remove, and modify items
- 💳 **Payment Integration** - Razorpay payment gateway
- 📍 **Order Tracking** - Real-time tracking with Google Maps
- 🔔 **Push Notifications** - Firebase Cloud Messaging
- 👤 **Authentication** - Firebase Authentication (email/password)
- ❤️ **Favorites** - Save your favorite restaurants
- 📱 **Beautiful UI** - Modern, responsive design with Google Fonts

## 🛠️ Technologies Used

- **Flutter & Dart** - Cross-platform development
- **Provider** - State management
- **Firebase** - Authentication, Cloud Messaging
- **Google Maps** - Location & tracking
- **Razorpay** - Payment processing
- **HTTP/Dio** - API integration
- **Google Fonts** - Beautiful typography
- **Geolocator** - Location services

## 📋 Prerequisites

- Flutter SDK (>=3.3.3)
- Android Studio / VS Code
- Android device or emulator
- Firebase account (for auth & notifications)
- Razorpay account (for payments)
- Google Maps API key

## 🚀 Getting Started

### 1. Install dependencies

```bash
flutter pub get
```

### 2. Configure Firebase (Optional for basic testing)

1. Create a Firebase project at [Firebase Console](https://console.firebase.google.com/)
2. Add Android app to your Firebase project
3. Download `google-services.json`
4. Place it in `android/app/` directory
5. Enable Authentication (Email/Password)
6. Enable Cloud Messaging

### 3. Configure Google Maps

Add your Google Maps API key to `android/app/src/main/AndroidManifest.xml`:

```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="YOUR_GOOGLE_MAPS_API_KEY"/>
```

Update `lib/utils/constants.dart`:

```dart
static const String googleMapsApiKey = 'YOUR_GOOGLE_MAPS_API_KEY';
```

### 4. Configure Razorpay

Update `lib/utils/constants.dart`:

```dart
static const String razorpayKeyId = 'rzp_test_your_key_id';
static const String razorpayKeySecret = 'your_key_secret';
```

### 5. Run the app

```bash
flutter run
```

## 📱 App Structure

```
lib/
├── main.dart                    # App entry point with providers
├── models/                      # Data models with JSON serialization
├── services/                    # Business logic & API integration
├── providers/                   # State management (Provider)
├── screens/                     # UI screens
├── widgets/                     # Reusable widgets
└── utils/                       # Constants, theme, helpers
```

## 🎯 Complete Feature Set

### ✅ Phase 1-3: Foundation
- Project structure & dependencies
- Models (Restaurant, FoodItem, CartItem, Order, User)
- Services (API, Auth, Location, Payment, Notifications)

### ✅ Phase 4-7: Core Features
- Home screen with restaurant listing
- Restaurant detail with menu browsing
- Cart management with Provider
- Cart screen with checkout

### ✅ Phase 8-9: Advanced Features
- Razorpay payment integration
- Google Maps order tracking
- Live location updates

### ✅ Phase 10-12: Polish
- Firebase notifications
- Authentication (Login/Signup)
- Splash screen & beautiful UI
- Profile management

## 🔑 Key Components

### State Management (Provider)
- **CartProvider**: Cart operations, price calculations
- **RestaurantProvider**: Restaurant data, search, favorites
- **AuthProvider**: User authentication, profile

### Services
- **ApiService**: Restaurant & menu data (dummy data included)
- **AuthService**: Firebase authentication
- **LocationService**: GPS, geocoding, distance calculation
- **PaymentService**: Razorpay integration
- **NotificationService**: Firebase Cloud Messaging

## 📝 Quick Start (Skip Configuration)

You can run the app immediately with dummy data:

```bash
flutter pub get
flutter run
```

- Click "Skip for now" on login screen
- Browse restaurants with dummy data
- Add items to cart
- Test UI without external services

## 🎨 UI Highlights

- Material Design 3
- Google Fonts (Poppins)
- Custom color scheme
- Smooth animations
- Responsive layout
- Beautiful gradient backgrounds

## 📄 License

Educational purposes only.

---

**For detailed setup instructions and API configuration, see inline comments in the code.**
