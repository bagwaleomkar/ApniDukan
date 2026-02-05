# ApniDukan - Developer Guide 👨‍💻

## Code Architecture

### Project Philosophy
- **Separation of Concerns**: UI, Logic, and Data are separated
- **Reusability**: Common widgets are extracted into components
- **Maintainability**: Clear naming conventions and comments
- **Scalability**: Easy to add new features and screens

## Key Concepts

### 1. Animation Implementation

#### Example: Button Scale Animation
```dart
// From animated_button.dart
class _AnimatedButtonState extends State<AnimatedButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: AppConstants.animationFast,
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }
}
```

**Key Points:**
- Use `SingleTickerProviderStateMixin` for animations
- Always dispose controllers in `dispose()`
- Use `AppConstants` for consistent durations

#### Example: Page Transition
```dart
// From splash_screen.dart
Navigator.of(context).pushReplacement(
  PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) =>
        const LoginScreen(),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(1.0, 0.0),
          end: Offset.zero,
        ).animate(animation),
        child: FadeTransition(
          opacity: animation,
          child: child,
        ),
      );
    },
    transitionDuration: AppConstants.animationNormal,
  ),
);
```

### 2. State Management

#### Simple State with setState
```dart
// From cart_screen.dart
void _updateQuantity(String productId, int delta) {
  setState(() {
    final newQuantity = (_cartItems[productId] ?? 0) + delta;
    if (newQuantity <= 0) {
      _cartItems.remove(productId);
    } else {
      _cartItems[productId] = newQuantity;
    }
  });
}
```

**When to use setState:**
- Simple UI updates
- Local screen state
- Prototypes and demos

**For Production:**
Consider Provider, Riverpod, or BLoC for complex state management.

### 3. Reusable Widgets

#### Creating a Custom Widget
```dart
// Example structure
class CustomWidget extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  
  const CustomWidget({
    super.key,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        child: Text(title),
      ),
    );
  }
}
```

### 4. Theme Implementation

#### Using Material 3 Theme
```dart
// From main.dart
ThemeData _buildTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      secondary: AppColors.accent,
    ),
    textTheme: GoogleFonts.poppinsTextTheme(),
    // ... more theme configurations
  );
}
```

**Benefits:**
- Consistent styling across app
- Easy theme switching (light/dark)
- Centralized color management

### 5. Navigation Patterns

#### Simple Navigation
```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => const NextScreen(),
  ),
);
```

#### Navigation with Data
```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => DetailScreen(
      data: myData,
    ),
  ),
);
```

#### Replace Navigation (No back)
```dart
Navigator.pushReplacement(
  context,
  MaterialPageRoute(
    builder: (context) => const NewScreen(),
  ),
);
```

## Common Patterns

### 1. Card-Based Layout
```dart
Card(
  margin: EdgeInsets.all(16),
  child: Padding(
    padding: EdgeInsets.all(16),
    child: Column(
      children: [
        // Your content here
      ],
    ),
  ),
)
```

### 2. List with Empty State
```dart
items.isEmpty
  ? Center(
      child: Text('No items found'),
    )
  : ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(items[index]),
        );
      },
    )
```

### 3. Loading State
```dart
isLoading
  ? CircularProgressIndicator()
  : ElevatedButton(
      onPressed: () {},
      child: Text('Submit'),
    )
```

### 4. Bottom Sheet Pattern
```dart
void _showBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(20),
      ),
    ),
    builder: (context) => Container(
      padding: EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Bottom sheet content
        ],
      ),
    ),
  );
}
```

## Adding New Features

### Example: Adding a New Screen

1. **Create Screen File**
```dart
// lib/screens/new_feature_screen.dart
import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/app_constants.dart';

class NewFeatureScreen extends StatefulWidget {
  const NewFeatureScreen({super.key});

  @override
  State<NewFeatureScreen> createState() => _NewFeatureScreenState();
}

class _NewFeatureScreenState extends State<NewFeatureScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Feature'),
      ),
      body: Center(
        child: Text('New Feature Content'),
      ),
    );
  }
}
```

2. **Add Navigation**
```dart
// From previous screen
onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const NewFeatureScreen(),
    ),
  );
}
```

### Example: Adding a New Reusable Widget

```dart
// lib/widgets/custom_chip.dart
import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class CustomChip extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback? onTap;

  const CustomChip({
    super.key,
    required this.label,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
```

## Performance Tips

### 1. Use const Constructors
```dart
// Good ✅
const Text('Hello')
const SizedBox(height: 16)

// Avoid ❌
Text('Hello')
SizedBox(height: 16)
```

### 2. Avoid Rebuilds
```dart
// Extract to const widget
class _HeaderWidget extends StatelessWidget {
  const _HeaderWidget();
  
  @override
  Widget build(BuildContext context) {
    return Text('Header');
  }
}
```

### 3. Use ListView.builder
```dart
// Good ✅ - Only builds visible items
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) {
    return ListTile(title: Text(items[index]));
  },
)

// Avoid ❌ - Builds all items at once
ListView(
  children: items.map((item) => ListTile(title: Text(item))).toList(),
)
```

### 4. Image Optimization
```dart
Image.asset(
  'assets/images/product.jpg',
  cacheWidth: 400, // Reduces memory usage
  fit: BoxFit.cover,
)
```

## Testing Checklist

### Before Committing Code
- [ ] No syntax errors
- [ ] Hot reload works
- [ ] All screens accessible
- [ ] Animations are smooth
- [ ] No console warnings
- [ ] Images load correctly (or show placeholders)
- [ ] Navigation works both ways
- [ ] Back button behavior is correct
- [ ] Text is readable on all backgrounds
- [ ] Buttons respond to taps

### UI Testing
- [ ] Test on different screen sizes
- [ ] Test on different Android versions
- [ ] Test with different font scales
- [ ] Test with slow animations enabled
- [ ] Test offline (for images)

## Firebase Integration Guide

### 1. Setup Firebase Project
```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login
firebase login

# Initialize
flutterfire configure
```

### 2. Add Firebase Dependencies
```yaml
# pubspec.yaml
dependencies:
  firebase_core: ^2.24.0
  firebase_auth: ^4.15.0
  cloud_firestore: ^4.13.0
  firebase_storage: ^11.5.0
```

### 3. Initialize Firebase
```dart
// main.dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const ApniDukanApp());
}
```

### 4. Implement Authentication
```dart
// Firebase Auth Example
Future<void> signInWithPhone(String phoneNumber) async {
  await FirebaseAuth.instance.verifyPhoneNumber(
    phoneNumber: phoneNumber,
    verificationCompleted: (PhoneAuthCredential credential) async {
      await FirebaseAuth.instance.signInWithCredential(credential);
    },
    verificationFailed: (FirebaseAuthException e) {
      print('Verification failed: ${e.message}');
    },
    codeSent: (String verificationId, int? resendToken) {
      // Navigate to OTP screen
    },
    codeAutoRetrievalTimeout: (String verificationId) {},
  );
}
```

## Deployment Guide

### Android APK Build
```bash
# Build APK
flutter build apk --release

# Build App Bundle (for Play Store)
flutter build appbundle --release
```

### iOS Build
```bash
flutter build ios --release
```

### Web Build
```bash
flutter build web --release
```

## Code Quality Standards

### Naming Conventions
- **Classes**: PascalCase (e.g., `ProductCard`)
- **Variables**: camelCase (e.g., `cartItems`)
- **Constants**: camelCase with const (e.g., `const appName`)
- **Files**: snake_case (e.g., `product_card.dart`)
- **Private members**: _camelCase (e.g., `_controller`)

### Comments
```dart
/// Public API documentation
/// 
/// Describes what this does
class MyWidget extends StatelessWidget {
  // Private implementation detail
  final String _data;
  
  // TODO: Add feature X
  // FIXME: Handle edge case Y
}
```

### Error Handling
```dart
try {
  // Risky operation
} catch (e) {
  print('Error: $e');
  // Show user-friendly error
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('Something went wrong')),
  );
}
```

## Useful VS Code Shortcuts

- `Ctrl + Space`: Auto-complete
- `Ctrl + .`: Quick fix
- `Alt + Shift + F`: Format document
- `F2`: Rename symbol
- `Ctrl + Click`: Go to definition
- `Shift + Alt + O`: Organize imports

## Resources

### Documentation
- [Flutter Docs](https://docs.flutter.dev/)
- [Dart Docs](https://dart.dev/guides)
- [Material Design 3](https://m3.material.io/)

### Packages
- [pub.dev](https://pub.dev/) - Flutter packages
- [Firebase Docs](https://firebase.google.com/docs/flutter)

---

**Happy Development! 🚀**

Remember: Clean code is better than clever code!
