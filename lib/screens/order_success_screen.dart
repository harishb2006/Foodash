import 'package:flutter/material.dart';
import '../models/order.dart';
import '../utils/constants.dart';
import 'home_screen.dart';

class OrderSuccessScreen extends StatelessWidget {
  final Order order;

  const OrderSuccessScreen({
    super.key,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Success Animation
              SizedBox(
                height: 200,
                child: Icon(
                  Icons.check_circle,
                  size: 150,
                  color: AppColors.success,
                ),
                // TODO: Replace with Lottie animation when asset is added
                // Lottie.asset(
                //   'assets/animations/success.json',
                //   height: 200,
                //   repeat: false,
                // ),
              ),
              const SizedBox(height: 32),

              // Success Title
              const Text(
                'Order Delivered!',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.dark,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),

              // Success Message
              Text(
                'Your order from ${order.restaurant.name} has been delivered successfully',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.grey,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),

              // Order Details Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: AppStyles.defaultBorderRadius,
                  boxShadow: [AppStyles.cardShadow],
                ),
                child: Column(
                  children: [
                    _buildInfoRow(
                      'Order ID',
                      '#${order.id.substring(0, 8).toUpperCase()}',
                    ),
                    const Divider(height: 24),
                    _buildInfoRow(
                      'Total Amount',
                      '₹${order.totalAmount.toStringAsFixed(0)}',
                      isHighlight: true,
                    ),
                    const Divider(height: 24),
                    _buildInfoRow(
                      'Payment Method',
                      order.paymentMethod == 'COD'
                          ? 'Cash on Delivery'
                          : 'Online Payment',
                    ),
                    const Divider(height: 24),
                    _buildInfoRow(
                      'Items',
                      '${order.items.length} ${order.items.length > 1 ? 'items' : 'item'}',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Rating Prompt
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.accent.withOpacity(0.1),
                  borderRadius: AppStyles.defaultBorderRadius,
                  border: Border.all(
                    color: AppColors.accent.withOpacity(0.3),
                  ),
                ),
                child: Column(
                  children: [
                    const Text(
                      'How was your experience?',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.dark,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(5, (index) {
                        return IconButton(
                          icon: const Icon(Icons.star_outline),
                          color: AppColors.warning,
                          iconSize: 36,
                          onPressed: () {
                            // TODO: Handle rating
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Rated ${index + 1} stars'),
                                duration: const Duration(milliseconds: 800),
                              ),
                            );
                          },
                        );
                      }),
                    ),
                  ],
                ),
              ),
              const Spacer(),

              // Action Buttons
              Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                            builder: (context) => const HomeScreen(),
                          ),
                          (route) => false,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text(
                        'Back to Home',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                        // TODO: Navigate to order details
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('View order details'),
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: const BorderSide(color: AppColors.primary),
                      ),
                      child: const Text(
                        'View Order Details',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, {bool isHighlight = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 15,
            color: AppColors.grey,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isHighlight ? 18 : 15,
            fontWeight: isHighlight ? FontWeight.bold : FontWeight.w600,
            color: isHighlight ? AppColors.primary : AppColors.dark,
          ),
        ),
      ],
    );
  }
}
