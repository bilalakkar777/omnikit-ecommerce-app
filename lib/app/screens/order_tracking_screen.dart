import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../ecommerce_theme.dart';
import '../models/order.dart';

/// Order Tracking Screen with status stepper
class OrderTrackingScreen extends StatelessWidget {
  final Order order;

  const OrderTrackingScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: EcommerceTheme.background,
      appBar: AppBar(
        backgroundColor: EcommerceTheme.primary,
        foregroundColor: Colors.white,
        title: Text(
          'Track Order',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Map Placeholder
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: EcommerceTheme.primary.withValues(alpha: 0.1),
              ),
              child: Stack(
                children: [
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.map_outlined,
                          size: 48,
                          color: EcommerceTheme.primary,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Live Map View',
                          style: GoogleFonts.poppins(
                            color: EcommerceTheme.primary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    right: 16,
                    bottom: 16,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          '/live-map',
                          arguments: order,
                        );
                      },
                      icon: const Icon(Icons.fullscreen, size: 20),
                      label: const Text('Full Map'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: EcommerceTheme.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ETA Card
            Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: EcommerceTheme.surface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: EcommerceTheme.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.access_time,
                      color: EcommerceTheme.primary,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Estimated Delivery',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: EcommerceTheme.textMuted,
                        ),
                      ),
                      Text(
                        order.estimatedDelivery != null
                            ? '${order.estimatedDelivery!.hour}:${order.estimatedDelivery!.minute.toString().padLeft(2, '0')}'
                            : '2-3 Days',
                        style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Status Stepper
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _StatusStepper(currentStep: order.statusStep),
            ),

            const SizedBox(height: 24),

            // Driver Info (if available)
            if (order.driver != null) _DriverCard(driver: order.driver!),

            // Order Summary
            _OrderSummaryCard(order: order),

            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}

class _StatusStepper extends StatelessWidget {
  final int currentStep;

  const _StatusStepper({required this.currentStep});

  static const List<Map<String, dynamic>> _steps = [
    {'icon': Icons.receipt_long, 'label': 'Order Placed'},
    {'icon': Icons.restaurant, 'label': 'Preparing'},
    {'icon': Icons.inventory_2, 'label': 'Picked Up'},
    {'icon': Icons.local_shipping, 'label': 'Out for Delivery'},
    {'icon': Icons.check_circle, 'label': 'Delivered'},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: EcommerceTheme.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: List.generate(_steps.length, (index) {
          final step = _steps[index];
          final isCompleted = index <= currentStep;
          final isActive = index == currentStep;
          final isLast = index == _steps.length - 1;

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: isCompleted
                          ? EcommerceTheme.primary
                          : EcommerceTheme.textMuted.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      step['icon'],
                      size: 20,
                      color: isCompleted
                          ? Colors.white
                          : EcommerceTheme.textMuted,
                    ),
                  ),
                  if (!isLast)
                    Container(
                      width: 2,
                      height: 40,
                      color: isCompleted && index < currentStep
                          ? EcommerceTheme.primary
                          : EcommerceTheme.textMuted.withValues(alpha: 0.2),
                    ),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      step['label'],
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: isActive
                            ? FontWeight.w600
                            : FontWeight.w400,
                        color: isCompleted
                            ? EcommerceTheme.textDark
                            : EcommerceTheme.textMuted,
                      ),
                    ),
                    if (isActive)
                      Text(
                        'In progress...',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: EcommerceTheme.primary,
                        ),
                      ),
                    if (!isLast) const SizedBox(height: 24),
                  ],
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

class _DriverCard extends StatelessWidget {
  final Driver driver;

  const _DriverCard({required this.driver});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: EcommerceTheme.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: EcommerceTheme.primary.withValues(alpha: 0.1),
            child: Icon(Icons.person, color: EcommerceTheme.primary, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  driver.name,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Row(
                  children: [
                    Icon(Icons.star, size: 14, color: Colors.amber[600]),
                    const SizedBox(width: 4),
                    Text(
                      '${driver.rating}',
                      style: GoogleFonts.poppins(fontSize: 12),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      driver.vehicleInfo,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: EcommerceTheme.textMuted,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              // Call driver
            },
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.green.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.call, color: Colors.green),
            ),
          ),
          IconButton(
            onPressed: () {
              // Chat with driver
            },
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: EcommerceTheme.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.chat, color: EcommerceTheme.primary),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderSummaryCard extends StatelessWidget {
  final Order order;

  const _OrderSummaryCard({required this.order});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: EcommerceTheme.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Order #${order.orderNumber}',
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'From ${order.vendorName}',
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: EcommerceTheme.textMuted,
            ),
          ),
          const Divider(height: 24),
          ...order.items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Text(
                    '${item.quantity}x',
                    style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(width: 8),
                  Expanded(child: Text(item.product.name)),
                  Text('\$${item.itemTotal.toStringAsFixed(2)}'),
                ],
              ),
            ),
          ),
          const Divider(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total',
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
              ),
              Text(
                '\$${order.total.toStringAsFixed(2)}',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: EcommerceTheme.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
