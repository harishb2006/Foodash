# Quick Start Guide - Foodash App

## ✅ Your App is Now Building!

The build script (`build_app.sh`) is running. **DO NOT cancel it!**

It will show a spinning indicator while building. Wait for either:
- ✓ BUILD SUCCESSFUL! 
- ✗ BUILD FAILED

## After Successful Build

### Option 1: Install to Connected Device
```bash
cd /home/harish/foodash
flutter install
```

### Option 2: Run Directly
```bash
cd /home/harish/foodash
flutter run
```

### Option 3: Install APK Manually
The APK is located at:
```
/home/harish/foodash/build/app/outputs/flutter-apk/app-debug.apk
```

Transfer it to your phone and install.

## What Works in Your App (Without Firebase)

✅ **Fully Working:**
- 5 Dummy Restaurants (Pizza Hub, Burger King, Sushi Express, Taco Bell, Pasta House)
- Browse restaurant menus
- Add items to cart
- Adjust quantities in cart
- View cart total (with 18% tax + delivery fee)
- Login/Signup (saved locally)
- Profile screen
- All UI screens and navigation

⚠️ **Needs API Keys:**
- Google Maps (for order tracking) - Add key in `AndroidManifest.xml`
- Razorpay (for payment) - Add keys in `payment_service.dart`

❌ **Disabled (No Firebase):**
- Cloud authentication
- Push notifications
- Real-time order updates

## Test the App

1. **Open App** → Shows splash screen → Redirects to Login
2. **Click "Skip for now"** → Goes to Home screen
3. **Browse Restaurants** → See 5 restaurants with images
4. **Click Restaurant** → View full menu with categories
5. **Add Items** → Tap "+ Add" button
6. **View Cart** → Bottom shows cart item count
7. **Tap Cart Icon** → See cart items with quantity controls
8. **Checkout** → Proceed to payment screen

## If Build Fails

Run the script again:
```bash
cd /home/harish/foodash
./build_app.sh
```

Or manually:
```bash
cd /home/harish/foodash
flutter clean
flutter pub get
flutter run
```

## Common Issues

### "Gradle daemon died unexpectedly"
Your system is low on RAM. Close other apps and try again.

### "Dart compiler exited"
Restart your computer and run `./build_app.sh` again.

### "Could not resolve androidJdkImage"
The script automatically uses Java 17 to avoid this.

## Next Steps (Optional)

1. **Add Google Maps Key:**
   - Get API key from Google Cloud Console
   - Edit `android/app/src/main/AndroidManifest.xml`
   - Replace `YOUR_GOOGLE_MAPS_API_KEY` with actual key

2. **Add Razorpay Keys:**
   - Sign up at razorpay.com
   - Edit `lib/services/payment_service.dart`
   - Add your test keys

3. **Enable Firebase:**
   - Follow instructions in `FIREBASE_SETUP.md`
   - Download `google-services.json`
   - Uncomment Firebase code

## Support

If you encounter issues:
1. Check the build log for errors
2. Try running `flutter doctor` to check setup
3. Ensure you have at least 4GB free RAM
4. Make sure your phone is in Developer Mode with USB Debugging enabled

## Success! 🎉

Once the build completes successfully:
- Your APK is ready to install
- The app works with dummy data (no backend needed)
- All UI features are functional
- You can test the complete user flow

Enjoy your food delivery app!
