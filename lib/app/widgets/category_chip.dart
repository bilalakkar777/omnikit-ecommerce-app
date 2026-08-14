import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../ecommerce_theme.dart';
import '../ecommerce_data.dart';

class CategoryChip extends StatelessWidget {
  final Category category;
  final VoidCallback onTap;

  const CategoryChip({super.key, required this.category, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: EcommerceTheme.categoryBg,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(category.icon, size: 32, color: EcommerceTheme.primary),
          ),
          const SizedBox(height: 8),
          Text(
            category.name,
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: EcommerceTheme.textDark,
            ),
          ),
        ],
      ),
    );
  }
}
