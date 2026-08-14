import 'package:flutter/material.dart';

import 'dart:ui';
import 'package:google_fonts/google_fonts.dart';

class EcommerceSplashScreen extends StatelessWidget {
  const EcommerceSplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor = const Color(0xFF4A5B67);
    final Color iconColor = const Color(0xFF6F8390);
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Stack(
        children: [
          // --- Background Elements ---

          // Dashed Curve Lines
          Positioned.fill(
            child: CustomPaint(
              painter: DashedPathPainter(
                color: Colors.white.withValues(alpha: 0.25),
              ),
            ),
          ),

          // Floating Shopping Bag (Top Center-Right)
          Positioned(
            top: screenHeight * 0.08,
            right: screenWidth * 0.25,
            child: Transform.rotate(
              angle: -0.15,
              child: Icon(
                Icons.shopping_bag_outlined,
                size: 55,
                color: iconColor.withValues(alpha: 0.35),
              ),
            ),
          ),

          // Floating Tag (Top Left)
          Positioned(
            top: screenHeight * 0.18,
            left: screenWidth * 0.12,
            child: Transform.rotate(
              angle: 0.4,
              child: Icon(
                Icons.local_offer_outlined,
                size: 45,
                color: iconColor.withValues(alpha: 0.35),
              ),
            ),
          ),

          // Floating Tag (Top Right)
          Positioned(
            top: screenHeight * 0.15,
            right: screenWidth * 0.08,
            child: Transform.rotate(
              angle: -0.4,
              child: Icon(
                Icons.local_offer_outlined,
                size: 35,
                color: iconColor.withValues(alpha: 0.35),
              ),
            ),
          ),

          // Floating Bag (Middle Left)
          Positioned(
            top: screenHeight * 0.42,
            left: screenWidth * 0.05,
            child: Transform.rotate(
              angle: -0.2,
              child: Icon(
                Icons.shopping_bag_outlined,
                size: 70,
                color: iconColor.withValues(alpha: 0.3),
              ),
            ),
          ),

          // --- Main Shopping Cart Image (Upper-Right Area) ---
          Positioned(
            top: screenHeight * 0.12,
            right: -screenWidth * 0.15,
            child: Transform.rotate(
              angle: -0.08,
              child: SizedBox(
                width: screenWidth * 1.0,
                height: screenHeight * 0.45,
                child: Image.asset(
                  'assets/images/ecommerce/Shopping basket.png',
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),

          // --- Phone Image (Bottom-Right) ---
          Positioned(
            bottom: screenHeight * 0.22,
            right: screenWidth * 0.05,
            child: Transform.rotate(
              angle: 0.35,
              child: SizedBox(
                width: 100,
                height: 100,
                child: Image.asset(
                  'assets/images/ecommerce/phone.png',
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),

          // --- Main Content (Text & Button) ---
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // Text: "Ready to shop?"
                  Text(
                    "Ready",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      height: 1.0,
                    ),
                  ),
                  Text(
                    "to shop?",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      height: 1.15,
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Button: "Start Shopping"
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/onboarding');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: backgroundColor,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Text(
                        "Start Shopping",
                        style: GoogleFonts.poppins(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 50),
                ],
              ),
            ),
          ),

          // Sparkle Star at bottom-right
          Positioned(
            right: 20,
            bottom: 20,
            child: Icon(
              Icons.auto_awesome,
              color: Colors.white.withValues(alpha: 0.5),
              size: 32,
            ),
          ),
        ],
      ),
    );
  }
}

// --- Custom Painter for the background dashed line ---
class DashedPathPainter extends CustomPainter {
  final Color color;

  DashedPathPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    // Create a curved path from top-middle towards left
    final path = Path();
    path.moveTo(size.width * 0.6, 0);
    path.quadraticBezierTo(
      size.width * 0.5,
      size.height * 0.15, // Control point
      size.width * 0.1,
      size.height * 0.3, // End point
    );

    // Create another curve near bottom
    final path2 = Path();
    path2.moveTo(size.width * 0.2, size.height * 0.5);
    path2.quadraticBezierTo(
      size.width * 0.5,
      size.height * 0.65,
      size.width * 0.6,
      size.height * 0.8,
    );

    _drawDashedPath(canvas, path, paint);
    _drawDashedPath(canvas, path2, paint);
  }

  void _drawDashedPath(Canvas canvas, Path path, Paint paint) {
    final PathMetrics pathMetrics = path.computeMetrics();
    for (PathMetric pathMetric in pathMetrics) {
      double distance = 0.0;
      while (distance < pathMetric.length) {
        final double len = 6.0; // Dash length
        canvas.drawPath(
          pathMetric.extractPath(distance, distance + len),
          paint,
        );
        distance += 10.0; // Space between dashes
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
