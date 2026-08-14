import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../ecommerce_theme.dart';
import '../models/vendor.dart';
import '../services/location_service.dart';

/// Stores Near Me Screen - Shows vendors sorted by distance
class StoresNearMeScreen extends StatelessWidget {
  const StoresNearMeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vendors = LocationService.getVendorsByDistance();

    return Scaffold(
      backgroundColor: EcommerceTheme.background,
      appBar: AppBar(
        backgroundColor: EcommerceTheme.primary,
        foregroundColor: Colors.white,
        title: Text(
          'Stores Near Me',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: vendors.length,
        itemBuilder: (context, index) {
          final vendor = vendors[index];
          return _VendorCard(vendor: vendor);
        },
      ),
    );
  }
}

class _VendorCard extends StatelessWidget {
  final Vendor vendor;

  const _VendorCard({required this.vendor});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: EcommerceTheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: InkWell(
        onTap: () {
          // Navigate to vendor products
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Vendor Logo
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: EcommerceTheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.store,
                  size: 30,
                  color: EcommerceTheme.primary,
                ),
              ),
              const SizedBox(width: 16),
              // Vendor Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            vendor.name,
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: EcommerceTheme.textDark,
                            ),
                          ),
                        ),
                        // Distance Badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: EcommerceTheme.primary.withValues(
                              alpha: 0.1,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            LocationService.formatDistance(vendor.distance),
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: EcommerceTheme.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      vendor.address,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: EcommerceTheme.textMuted,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        // Rating
                        Icon(Icons.star, size: 14, color: Colors.amber[600]),
                        const SizedBox(width: 4),
                        Text(
                          '${vendor.rating}',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          ' (${vendor.reviewCount})',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: EcommerceTheme.textMuted,
                          ),
                        ),
                        const Spacer(),
                        // Delivery Time
                        Icon(
                          Icons.local_shipping_outlined,
                          size: 14,
                          color: EcommerceTheme.textMuted,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          vendor.estimatedDelivery,
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: EcommerceTheme.textMuted,
                          ),
                        ),
                      ],
                    ),
                    // Open/Closed Status
                    if (!vendor.isOpen)
                      Container(
                        margin: const EdgeInsets.only(top: 8),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'Closed',
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: Colors.red,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.chevron_right, color: EcommerceTheme.textMuted),
            ],
          ),
        ),
      ),
    );
  }
}
