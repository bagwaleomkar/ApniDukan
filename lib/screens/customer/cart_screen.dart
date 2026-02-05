import 'package:flutter/material.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_constants.dart';
import '../../utils/dummy_data.dart';
import '../../widgets/animated_button.dart';
import 'order_status_screen.dart';

/// Cart Screen with quantity controls and place order
class CartScreen extends StatefulWidget {
  final Map<String, int> cartItems;

  const CartScreen({super.key, required this.cartItems});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  late Map<String, int> _cartItems;
  bool _isPlacingOrder = false;

  @override
  void initState() {
    super.initState();
    _cartItems = Map.from(widget.cartItems);
  }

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

  double _calculateTotal() {
    double total = 0;
    _cartItems.forEach((productId, quantity) {
      final product = DummyData.products.firstWhere(
        (p) => p['id'] == productId,
      );
      total += (product['price'] as double) * quantity;
    });
    return total;
  }

  void _placeOrder() {
    setState(() {
      _isPlacingOrder = true;
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => const OrderStatusScreen(orderId: 'ORD123'),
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
        title: const Text('My Cart'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _cartItems.isEmpty ? _buildEmptyCart() : _buildCartContent(),
      bottomNavigationBar: _cartItems.isEmpty
          ? null
          : _buildBottomBar(),
    );
  }

  Widget _buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 100,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: AppConstants.spacingLarge),
          Text(
            'Your cart is empty',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: AppConstants.spacingSmall),
          Text(
            'Add items to get started',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartContent() {
    return ListView.builder(
      padding: const EdgeInsets.all(AppConstants.spacingMedium),
      itemCount: _cartItems.length,
      itemBuilder: (context, index) {
        final productId = _cartItems.keys.elementAt(index);
        final quantity = _cartItems[productId]!;
        final product = DummyData.products.firstWhere(
          (p) => p['id'] == productId,
        );

        return _buildCartItem(product, quantity);
      },
    );
  }

  Widget _buildCartItem(Map<String, dynamic> product, int quantity) {
    final productId = product['id'];
    final price = product['price'] as double;
    final total = price * quantity;

    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.spacingMedium),
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacingMedium),
        child: Row(
          children: [
            // Product Image
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
              ),
              child: product['image'] != null
                  ? ClipRRect(
                      borderRadius:
                          BorderRadius.circular(AppConstants.radiusMedium),
                      child: Image.asset(
                        product['image'],
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(
                            Icons.shopping_bag_outlined,
                            size: 32,
                            color: Colors.grey.shade400,
                          );
                        },
                      ),
                    )
                  : Icon(
                      Icons.shopping_bag_outlined,
                      size: 32,
                      color: Colors.grey.shade400,
                    ),
            ),
            const SizedBox(width: AppConstants.spacingMedium),
            
            // Product Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product['name'],
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product['unit'],
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '₹${total.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
            
            // Quantity Controls
            _buildQuantityControls(productId, quantity),
          ],
        ),
      ),
    );
  }

  Widget _buildQuantityControls(String productId, int quantity) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
      ),
      child: Row(
        children: [
          // Decrease Button
          InkWell(
            onTap: () => _updateQuantity(productId, -1),
            borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
            child: Container(
              padding: const EdgeInsets.all(8),
              child: const Icon(
                Icons.remove,
                color: AppColors.primary,
                size: 20,
              ),
            ),
          ),
          
          // Quantity
          AnimatedSwitcher(
            duration: AppConstants.animationFast,
            transitionBuilder: (child, animation) {
              return ScaleTransition(scale: animation, child: child);
            },
            child: Container(
              key: ValueKey(quantity),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                '$quantity',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
          
          // Increase Button
          InkWell(
            onTap: () => _updateQuantity(productId, 1),
            borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
            child: Container(
              padding: const EdgeInsets.all(8),
              child: const Icon(
                Icons.add,
                color: AppColors.primary,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    final total = _calculateTotal();
    
    return Container(
      padding: const EdgeInsets.all(AppConstants.spacingMedium),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Total
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total Amount',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  '₹${total.toStringAsFixed(0)}',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spacingMedium),
            
            // Place Order Button
            AnimatedButton(
              text: 'Place Order',
              onPressed: _placeOrder,
              isLoading: _isPlacingOrder,
              icon: Icons.check_circle_outline,
            ),
          ],
        ),
      ),
    );
  }
}
