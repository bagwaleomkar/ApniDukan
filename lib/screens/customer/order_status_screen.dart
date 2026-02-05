import 'package:flutter/material.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_constants.dart';

/// Order Status Screen with animated stepper
/// Shows: Pending → Accepted → Delivered
class OrderStatusScreen extends StatefulWidget {
  final String orderId;

  const OrderStatusScreen({super.key, required this.orderId});

  @override
  State<OrderStatusScreen> createState() => _OrderStatusScreenState();
}

class _OrderStatusScreenState extends State<OrderStatusScreen>
    with SingleTickerProviderStateMixin {
  int _currentStep = 0;
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  final List<String> _steps = ['Pending', 'Accepted', 'Delivered'];
  final List<IconData> _stepIcons = [
    Icons.pending_outlined,
    Icons.check_circle_outline,
    Icons.local_shipping_outlined,
  ];

  @override
  void initState() {
    super.initState();
    
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeIn,
      ),
    );

    _controller.forward();

    // Simulate order status updates
    _simulateOrderProgress();
  }

  void _simulateOrderProgress() {
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _currentStep = 1;
        });
      }
    });

    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        setState(() {
          _currentStep = 2;
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Order Status'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
        ),
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConstants.spacingLarge),
          child: Column(
            children: [
              // Success Icon
              AnimatedContainer(
                duration: AppConstants.animationNormal,
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: _currentStep == 2
                      ? AppColors.success.withOpacity(0.2)
                      : AppColors.primary.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _currentStep == 2 ? Icons.check_circle : Icons.shopping_bag,
                  size: 50,
                  color: _currentStep == 2 ? AppColors.success : AppColors.primary,
                ),
              ),
              const SizedBox(height: AppConstants.spacingLarge),
              
              // Order ID
              Text(
                'Order #${widget.orderId}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: AppConstants.spacingSmall),
              Text(
                _currentStep == 2
                    ? 'Order Delivered Successfully!'
                    : 'Your order is being processed',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: AppConstants.spacingXLarge),
              
              // Order Status Stepper
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppConstants.spacingLarge),
                  child: Column(
                    children: [
                      for (int i = 0; i < _steps.length; i++)
                        _buildStepItem(i),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.spacingLarge),
              
              // Order Details Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppConstants.spacingLarge),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Order Details',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: AppConstants.spacingMedium),
                      _buildDetailRow('Order ID', widget.orderId),
                      _buildDetailRow('Shop', 'Ramesh Kirana Store'),
                      _buildDetailRow('Items', '3'),
                      _buildDetailRow('Total', '₹540'),
                      _buildDetailRow('Date', '05 Feb 2026'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepItem(int index) {
    final isCompleted = index <= _currentStep;
    final isActive = index == _currentStep;
    
    return Column(
      children: [
        Row(
          children: [
            // Step Icon
            AnimatedContainer(
              duration: AppConstants.animationNormal,
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: isCompleted
                    ? AppColors.primary
                    : Colors.grey.shade200,
                shape: BoxShape.circle,
              ),
              child: Icon(
                isCompleted ? Icons.check : _stepIcons[index],
                color: isCompleted ? Colors.white : Colors.grey.shade500,
                size: 24,
              ),
            ),
            const SizedBox(width: AppConstants.spacingMedium),
            
            // Step Text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _steps[index],
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                      color: isCompleted
                          ? AppColors.textPrimary
                          : AppColors.textSecondary,
                    ),
                  ),
                  if (isActive)
                    Text(
                      'In Progress',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
        
        // Connector Line
        if (index < _steps.length - 1)
          Container(
            margin: const EdgeInsets.only(left: 24, top: 8, bottom: 8),
            child: AnimatedContainer(
              duration: AppConstants.animationNormal,
              width: 2,
              height: 30,
              color: index < _currentStep
                  ? AppColors.primary
                  : Colors.grey.shade300,
            ),
          ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade600,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
