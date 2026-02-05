# ApniDukan - Quick Start Guide 🚀

## Setup Instructions

### Step 1: Install Flutter
If you haven't installed Flutter yet:
```bash
# Visit https://flutter.dev/docs/get-started/install
# Download and install Flutter SDK for your OS
```

### Step 2: Verify Installation
```bash
flutter doctor
```
Make sure all checkmarks are green ✅

### Step 3: Navigate to Project
```bash
cd ApniDukan
```

### Step 4: Get Dependencies
```bash
flutter pub get
```

### Step 5: Run the App
```bash
# For connected device
flutter run

# For specific device
flutter devices  # List available devices
flutter run -d <device-id>

# For Chrome (web)
flutter run -d chrome
```

## 🎯 Testing Different App Roles

### Test as Customer
1. Start app → Splash Screen appears
2. Login Screen → Enter any 10-digit number
3. Select a shop from the list
4. Browse and add products to cart
5. Go to cart and place order
6. Track order status

### Test as Shopkeeper
1. Navigate to: `lib/screens/shopkeeper/shopkeeper_login_screen.dart`
2. Temporarily change main.dart to start with ShopkeeperLoginScreen
3. Login with any credentials
4. View dashboard, add products, manage orders

### Test as Admin
1. Navigate to: `lib/screens/admin/admin_login_screen.dart`
2. Temporarily change main.dart to start with AdminLoginScreen
3. Login with any credentials
4. Approve shops, view all orders

## 🔄 Switching Between Roles

### Method 1: Change Main Entry Point
Edit `lib/main.dart`:

**For Customer App (Default):**
```dart
home: const SplashScreen(),
```

**For Shopkeeper App:**
```dart
import 'screens/shopkeeper/shopkeeper_login_screen.dart';
// ...
home: const ShopkeeperLoginScreen(),
```

**For Admin App:**
```dart
import 'screens/admin/admin_login_screen.dart';
// ...
home: const AdminLoginScreen(),
```

## 📱 Running on Different Platforms

### Android
```bash
flutter run
```

### iOS (Mac only)
```bash
flutter run
```

### Web
```bash
flutter run -d chrome
```

### Desktop (Windows/Mac/Linux)
```bash
flutter run -d windows  # Windows
flutter run -d macos    # Mac
flutter run -d linux    # Linux
```

## 🐛 Common Issues & Solutions

### Issue: Package not found
```bash
flutter pub get
flutter pub upgrade
```

### Issue: Google Fonts not loading
- Ensure internet connection is active
- Fonts are downloaded on first run

### Issue: Images not showing
- This is expected - image assets are placeholders
- Add your own images to `assets/images/`
- Update image paths in dummy_data.dart

### Issue: Hot reload not working
```bash
# Press 'r' in terminal for hot reload
# Press 'R' for hot restart
```

## 📂 Adding Custom Images

1. Create assets folder:
```bash
mkdir -p assets/images
```

2. Add images to `assets/images/`:
   - shop1.jpg
   - shop2.jpg
   - atta.jpg
   - rice.jpg
   - etc.

3. Update `pubspec.yaml` (already configured):
```yaml
flutter:
  assets:
    - assets/images/
```

## 🎨 Customization Tips

### Change App Colors
Edit: `lib/utils/app_colors.dart`

### Change App Name
Edit: `lib/utils/app_constants.dart`

### Add More Products
Edit: `lib/utils/dummy_data.dart`

### Modify Animations
Edit: Animation durations in `lib/utils/app_constants.dart`

## 📊 Project Statistics

- **Total Screens**: 14
- **Reusable Widgets**: 3+
- **Lines of Code**: ~3000+
- **Animation Types**: 6+
- **Supported Platforms**: Android, iOS, Web

## 🔥 Hot Tips

1. **Use Hot Reload**: Press `r` during development
2. **Debug Mode**: Use Flutter DevTools for debugging
3. **Performance**: Use `const` constructors wherever possible
4. **Testing**: Test on different screen sizes

## 📖 Learning Path

1. ✅ Study project structure
2. ✅ Understand widget composition
3. ✅ Learn animation patterns
4. ✅ Explore navigation flow
5. ✅ Practice state management
6. ✅ Add Firebase integration (optional)

## 🎯 Next Steps

### For Beginners
- Explore each screen file
- Understand widget hierarchy
- Modify colors and text
- Add new dummy data

### For Intermediate
- Implement real authentication
- Add local database (SQLite)
- Create unit tests
- Optimize performance

### For Advanced
- Integrate Firebase
- Add payment gateway
- Implement push notifications
- Deploy to app stores

## 📞 Need Help?

### Resources
- [Flutter Documentation](https://docs.flutter.dev/)
- [Material Design](https://m3.material.io/)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Flutter YouTube Channel](https://www.youtube.com/c/flutterdev)

### Commands Cheat Sheet
```bash
flutter doctor          # Check installation
flutter pub get         # Install dependencies
flutter run             # Run app
flutter clean           # Clean build files
flutter build apk       # Build Android APK
flutter build ios       # Build iOS app
```

---

**Happy Coding! 🎉**

If you encounter any issues, make sure:
1. Flutter is properly installed
2. Dependencies are installed (`flutter pub get`)
3. Device/Emulator is connected
4. No syntax errors in code
