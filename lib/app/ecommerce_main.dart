import 'package:flutter/material.dart';
import 'ecommerce_theme.dart';
import 'ecommerce_data.dart';
import 'models/order.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/ecommerce_onboarding_screen.dart';
import 'screens/ecommerce_home_screen.dart';
import 'screens/product_details_screen.dart';
import 'screens/category_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/ecommerce_splash_screen.dart';
import 'screens/ecommerce_logo_splash.dart';
import 'screens/stores_near_me_screen.dart';
import 'screens/search_results_screen.dart';
import 'screens/wallet_screen.dart';
import 'screens/address_book_screen.dart';
import 'screens/order_tracking_screen.dart';
import 'screens/live_map_screen.dart';
import 'screens/otp_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/my_orders_screen.dart';

class EcommerceApp extends StatelessWidget {
  const EcommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Furniture Shop',
      theme: ThemeData(
        scaffoldBackgroundColor: EcommerceTheme.background,
        primaryColor: EcommerceTheme.primary,
        colorScheme: ColorScheme.light(
          primary: EcommerceTheme.primary,
          secondary: EcommerceTheme.accent,
          surface: EcommerceTheme.surface,
        ),
      ),
      // Start with logo splash screen
      home: const EcommerceLogoSplash(),
      routes: {
        '/splash': (context) => const EcommerceSplashScreen(),
        '/onboarding': (context) => const EcommerceOnboardingScreen(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/forgot-password': (context) => const ForgotPasswordScreen(),
        '/home': (context) => const EcommerceHomeScreen(),
        '/cart': (context) => const CartScreen(),
        '/checkout': (context) => const CheckoutScreen(),
        '/stores-near-me': (context) => const StoresNearMeScreen(),
        '/search': (context) => const SearchResultsScreen(),
        '/wallet': (context) => const WalletScreen(),
        '/address-book': (context) => const AddressBookScreen(),
        '/otp': (context) => const OTPScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/orders': (context) => const MyOrdersScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/product') {
          final product = settings.arguments as Product;
          return MaterialPageRoute(
            builder: (context) => ProductDetailsScreen(product: product),
          );
        }
        if (settings.name == '/category') {
          final category = settings.arguments as String;
          return MaterialPageRoute(
            builder: (context) => CategoryScreen(category: category),
          );
        }
        if (settings.name == '/order-tracking') {
          final order = settings.arguments as Order;
          return MaterialPageRoute(
            builder: (context) => OrderTrackingScreen(order: order),
          );
        }
        if (settings.name == '/live-map') {
          final order = settings.arguments as Order;
          return MaterialPageRoute(
            builder: (context) => LiveMapScreen(order: order),
          );
        }
        return null;
      },
    );
  }
}
