import 'package:flutter/material.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_constants.dart';
import '../../utils/dummy_data.dart';
import '../../widgets/shop_card.dart';
import 'home_screen.dart';

/// Select Nearby Shop Screen
/// Shows list of local shops with tap animation
class SelectShopScreen extends StatefulWidget {
  const SelectShopScreen({super.key});

  @override
  State<SelectShopScreen> createState() => _SelectShopScreenState();
}

class _SelectShopScreenState extends State<SelectShopScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  String? _selectedShopId;

  @override
  void initState() {
    super.initState();
    
    // Fade animation for list items
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeIn,
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleShopSelection(String shopId, String shopName) {
    setState(() {
      _selectedShopId = shopId;
    });

    // Animate selection and navigate
    Future.delayed(AppConstants.animationNormal, () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                HomeScreen(shopName: shopName),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              return FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0.0, 0.1),
                    end: Offset.zero,
                  ).animate(animation),
                  child: child,
                ),
              );
            },
            transitionDuration: AppConstants.animationSlow,
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Select Your Shop'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppConstants.spacingLarge),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        color: AppColors.primary,
                        size: 24,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Delivering to',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            Text(
                              'Village Name, District',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // Shops List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(AppConstants.spacingMedium),
                itemCount: DummyData.shops.length,
                itemBuilder: (context, index) {
                  final shop = DummyData.shops[index];
                  final isSelected = _selectedShopId == shop['id'];
                  
                  return AnimatedContainer(
                    duration: AppConstants.animationFast,
                    transform: Matrix4.identity()
                      ..scale(isSelected ? 0.98 : 1.0),
                    child: AnimatedOpacity(
                      duration: AppConstants.animationFast,
                      opacity: isSelected ? 0.7 : 1.0,
                      child: ShopCard(
                        name: shop['name'],
                        distance: shop['distance'],
                        rating: shop['rating'],
                        isOpen: shop['isOpen'],
                        image: shop['image'],
                        onTap: () => _handleShopSelection(
                          shop['id'],
                          shop['name'],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            
            // Info Banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppConstants.spacingMedium),
              margin: const EdgeInsets.all(AppConstants.spacingMedium),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                border: Border.all(
                  color: AppColors.primary.withOpacity(0.3),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: AppColors.primary,
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Select a shop near you for faster delivery',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.primary.withOpacity(0.9),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
