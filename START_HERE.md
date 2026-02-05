# 🚀 Run This First!

## Quick Commands

Open terminal in the ApniDukan folder and run:

```bash
# 1. Install dependencies
flutter pub get

# 2. Check if everything is set up
flutter doctor

# 3. Run the app
flutter run
```

That's it! The app should launch on your connected device or emulator.

## What You'll See

1. **Splash Screen** → Beautiful animated logo
2. **Login Screen** → Enter any 10-digit number
3. **Select Shop** → Choose any shop
4. **Home Screen** → Browse products and add to cart
5. **Explore** → Navigate through all features!

## Testing Different Roles

### Test Customer App (Default)
- Just run the app as-is
- It starts with the customer flow

### Test Shopkeeper App
Edit `lib/main.dart`, change line 26 from:
```dart
home: const SplashScreen(),
```
to:
```dart
home: const ShopkeeperLoginScreen(),
```
Don't forget to add import:
```dart
import 'screens/shopkeeper/shopkeeper_login_screen.dart';
```

### Test Admin App
Edit `lib/main.dart`, change line 26 to:
```dart
home: const AdminLoginScreen(),
```
Add import:
```dart
import 'screens/admin/admin_login_screen.dart';
```

## Common First-Run Issues

### Issue: Command not found
**Solution**: Install Flutter first
- Visit: https://flutter.dev/docs/get-started/install

### Issue: No devices found
**Solution**: 
- Connect Android phone via USB (enable USB debugging)
- OR start Android emulator from Android Studio
- OR run on Chrome: `flutter run -d chrome`

### Issue: Package errors
**Solution**:
```bash
flutter clean
flutter pub get
flutter run
```

## What's Included

✅ 14 Complete Screens  
✅ Beautiful Animations  
✅ Material 3 Design  
✅ Reusable Components  
✅ Dummy Data (no backend needed)  
✅ Full Documentation  

## File Structure at a Glance

```
ApniDukan/
├── lib/
│   ├── main.dart              👈 Start here
│   ├── screens/               👈 All 14 screens
│   ├── widgets/               👈 Reusable components
│   └── utils/                 👈 Colors, constants, data
├── README.md                  👈 Full documentation
├── QUICKSTART.md              👈 Detailed setup guide
└── SCREENS_SUMMARY.md         👈 All screens list
```

## Pro Tips

💡 Press `r` in terminal for hot reload during development  
💡 Press `R` for hot restart  
💡 Press `q` to quit  
💡 Use `flutter doctor` if something doesn't work  

## Need Help?

1. Read `README.md` for overview
2. Check `QUICKSTART.md` for detailed setup
3. See `DEVELOPMENT.md` for code examples
4. Review `SCREENS_SUMMARY.md` for all features

## All Set! 🎉

Your ApniDukan app is ready to run. Enjoy exploring all 14 screens with beautiful animations and modern design!

---

**Questions?**
- Flutter Docs: https://docs.flutter.dev/
- Material Design: https://m3.material.io/
- Dart Language: https://dart.dev/

Happy Coding! 👨‍💻
