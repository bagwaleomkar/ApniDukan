# ApniDukan - Rural Grocery Delivery App 🛒

**"Your Village. Your Shop. Your App."**

A modern, rural-friendly mobile application UI built with Flutter that connects village customers with nearby local shopkeepers for grocery delivery.

## 📱 Features

### Customer App
- **Splash Screen** - Animated app introduction
- **Login** - Mobile number authentication
- **Shop Selection** - Choose from nearby local shops
- **Home Screen** - Browse products with search functionality
- **Shopping Cart** - Add/remove items with quantity controls
- **Order Tracking** - Real-time order status with stepper animation
- **Order History** - View past orders
- **Profile Management** - User settings and preferences

### Shopkeeper App
- **Shopkeeper Login** - Secure authentication
- **Dashboard** - Overview of orders, revenue, and stats
- **Product Management** - Add, edit, and manage inventory
- **Order Management** - Accept/reject/deliver orders with status updates

### Admin Portal
- **Admin Login** - Secure admin access
- **Shop Approvals** - Review and approve new shop registrations
- **Orders Overview** - Monitor all platform orders
- **Analytics Dashboard** - Platform statistics and insights

## 🎨 Design System

### Color Theme
- **Primary**: Deep Green (#2E7D32)
- **Accent**: Light Orange (#FF9800)
- **Background**: Light Gray (#F5F5F5)
- **Status Colors**: Success, Warning, Error, Info

### Typography
- **Font Family**: Poppins (Google Fonts)
- **Sizes**: 10-40px with responsive scaling

### UI Components
- **Border Radius**: 8-20px for rounded corners
- **Elevation**: 2-8px for card shadows
- **Touch Targets**: Minimum 48px for accessibility
- **Spacing**: Consistent 4-32px spacing system

## 🎬 Animations

### Implemented Animations
1. **Page Transitions** - Fade + Slide animations
2. **Button Animations** - Ripple effect and scale on press
3. **Cart Animations** - Item scale animation on add
4. **List Animations** - Staggered fade-in for items
5. **Order Status** - Stepper progress animation
6. **Bottom Navigation** - Smooth tab transitions

### Animation Durations
- **Fast**: 200ms (Button presses)
- **Normal**: 300ms (Page transitions)
- **Slow**: 500ms (Complex animations)

## 📂 Project Structure

```
lib/
├── main.dart                 # App entry point
├── utils/
│   ├── app_colors.dart       # Color constants
│   ├── app_constants.dart    # App-wide constants
│   └── dummy_data.dart       # Sample data for UI
├── widgets/
│   ├── animated_button.dart  # Reusable animated button
│   ├── product_card.dart     # Product display component
│   └── shop_card.dart        # Shop display component
├── screens/
│   ├── splash_screen.dart    # App splash screen
│   ├── customer/
│   │   ├── login_screen.dart
│   │   ├── select_shop_screen.dart
│   │   ├── home_screen.dart
│   │   ├── cart_screen.dart
│   │   ├── order_status_screen.dart
│   │   ├── orders_screen.dart
│   │   └── profile_screen.dart
│   ├── shopkeeper/
│   │   ├── shopkeeper_login_screen.dart
│   │   ├── shopkeeper_dashboard.dart
│   │   ├── add_product_screen.dart
│   │   └── orders_management_screen.dart
│   └── admin/
│       ├── admin_login_screen.dart
│       ├── admin_dashboard.dart
│       └── shop_approval_screen.dart
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK (2.17.0 or higher)
- Android Studio / VS Code with Flutter extensions

### Installation

1. **Clone the repository**
```bash
cd ApniDukan
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run the app**
```bash
flutter run
```

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.2
  google_fonts: ^6.1.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^2.0.0
```

## 🎯 Key Features

### Customer Experience
✅ Simple and intuitive UI  
✅ Large touch targets for easy interaction  
✅ Minimal text, icon-based navigation  
✅ Real-time order tracking  
✅ Quick product search  
✅ Smart cart management  

### Shopkeeper Tools
✅ Easy product management  
✅ Order notification system  
✅ Quick accept/reject actions  
✅ Inventory tracking  
✅ Revenue analytics  

### Admin Controls
✅ Shop approval workflow  
✅ Platform-wide order monitoring  
✅ User management  
✅ Analytics dashboard  

## 🎨 UI Screenshots Reference

### Customer App Screens
1. **Splash** → Animated logo with tagline
2. **Login** → Mobile number input with slide animation
3. **Select Shop** → Card-based shop list with tap animation
4. **Home** → Product grid with search and bottom navigation
5. **Cart** → Quantity controls with live total
6. **Order Status** → Animated stepper (Pending → Accepted → Delivered)
7. **Orders History** → Past orders with status badges
8. **Profile** → User settings and account management

### Shopkeeper Screens
9. **Login** → Secure authentication
10. **Dashboard** → Stats cards and quick actions
11. **Add Product** → Image upload with form fields
12. **Orders** → Tabbed interface (Pending/Accepted/Delivered)

### Admin Screens
13. **Login** → Admin authentication
14. **Shop Approval** → Review pending shops
15. **Dashboard** → Platform overview with stats

## 🔧 Customization

### Changing Colors
Edit `lib/utils/app_colors.dart`:
```dart
static const Color primary = Color(0xFF2E7D32);
static const Color accent = Color(0xFFFF9800);
```

### Adjusting Animations
Edit `lib/utils/app_constants.dart`:
```dart
static const Duration animationNormal = Duration(milliseconds: 300);
```

### Adding Dummy Data
Edit `lib/utils/dummy_data.dart` to add more shops, products, or orders.

## 🌐 Firebase Integration Ready

The UI is structured to easily integrate Firebase:
- **Authentication**: Replace dummy login with Firebase Auth
- **Firestore**: Connect product/order data to Firestore
- **Storage**: Upload product images to Firebase Storage
- **Cloud Messaging**: Implement push notifications

## 📱 Responsive Design

- Optimized for screen sizes: 4.5" to 7"
- Works on low-end Android devices (Android 5.0+)
- Efficient rendering with minimal resource usage
- Lightweight animations for smooth performance

## 🎓 Learning Resources

This project demonstrates:
- Flutter Material 3 design implementation
- Custom animations with AnimationController
- Reusable widget architecture
- State management with setState
- Navigation and routing
- Form handling and validation
- Card-based layouts
- Bottom navigation implementation

## 📄 License

This project is created for educational and demonstration purposes.

## 👨‍💻 Development Notes

### Code Quality
- Clean and commented code
- Consistent naming conventions
- Modular component structure
- Separation of concerns

### Performance
- Optimized widget rebuilds
- Efficient list rendering
- Lightweight animations
- Minimal dependencies

## 🚧 Future Enhancements

- [ ] Firebase backend integration
- [ ] Real-time chat support
- [ ] Payment gateway integration
- [ ] GPS location tracking
- [ ] Multi-language support (Hindi, Regional)
- [ ] Voice search
- [ ] Offline mode
- [ ] Push notifications

## 📞 Support

For questions or issues, please refer to Flutter documentation:
- [Flutter Documentation](https://docs.flutter.dev/)
- [Material Design 3](https://m3.material.io/)
- [Google Fonts](https://pub.dev/packages/google_fonts)

---

**Built with ❤️ for Rural India**
