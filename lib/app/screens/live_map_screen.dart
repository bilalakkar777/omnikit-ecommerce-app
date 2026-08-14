import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../ecommerce_theme.dart';
import '../models/order.dart';

/// Live Map Screen - Full screen map with rider position
class LiveMapScreen extends StatelessWidget {
  final Order order;

  const LiveMapScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: EcommerceTheme.background,
      body: Stack(
        children: [
          // Map Placeholder (full screen)
          Container(
            width: double.infinity,
            height: double.infinity,
            color: EcommerceTheme.primary.withValues(alpha: 0.05),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.map,
                  size: 80,
                  color: EcommerceTheme.primary.withValues(alpha: 0.3),
                ),
                const SizedBox(height: 16),
                Text(
                  'Google Maps Integration',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    color: EcommerceTheme.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Real-time driver tracking',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: EcommerceTheme.textMuted,
                  ),
                ),
              ],
            ),
          ),

          // Back Button
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: CircleAvatar(
                backgroundColor: Colors.white,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  color: EcommerceTheme.textDark,
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
          ),

          // Bottom Card
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 20,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // ETA Banner
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: EcommerceTheme.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.access_time, color: EcommerceTheme.primary),
                        const SizedBox(width: 12),
                        Text(
                          'Arriving in ~${order.estimatedDelivery != null ? "30 min" : "2-3 days"}',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: EcommerceTheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Driver Info
                  if (order.driver != null)
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: EcommerceTheme.primary.withValues(
                            alpha: 0.1,
                          ),
                          child: Icon(
                            Icons.person,
                            color: EcommerceTheme.primary,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                order.driver!.name,
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                order.driver!.vehicleInfo,
                                style: GoogleFonts.poppins(
                                  fontSize: 13,
                                  color: EcommerceTheme.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Call Button
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.green.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.call, color: Colors.green),
                            onPressed: () {
                              // TODO: Implement call functionality
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Calling driver...'),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 8),
                        // Chat Button
                        Container(
                          decoration: BoxDecoration(
                            color: EcommerceTheme.primary.withValues(
                              alpha: 0.1,
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            icon: Icon(
                              Icons.chat,
                              color: EcommerceTheme.primary,
                            ),
                            onPressed: () {
                              // TODO: Implement chat functionality
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Opening chat...'),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),

                  const SizedBox(height: 20),

                  // Delivery Address
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: EcommerceTheme.background,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.location_on, color: EcommerceTheme.primary),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Delivery Address',
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: EcommerceTheme.textMuted,
                                ),
                              ),
                              Text(
                                order.deliveryAddress,
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
