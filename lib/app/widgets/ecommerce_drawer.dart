import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../ecommerce_theme.dart';
import '../cart_manager.dart';
import '../services/wallet_service.dart';

/// Premium animated side-menu drawer for the Ecommerce app.
/// Features staggered entrance animations, glassmorphism decorative
/// circles, profile header with wallet badge, and links to all major routes.
class EcommerceDrawer extends StatefulWidget {
  const EcommerceDrawer({super.key});

  @override
  State<EcommerceDrawer> createState() => _EcommerceDrawerState();
}

class _EcommerceDrawerState extends State<EcommerceDrawer>
    with TickerProviderStateMixin {
  late final AnimationController _bgController;
  late final AnimationController _itemsController;
  late final Animation<double> _headerFade;

  final CartManager _cartManager = CartManager();
  final WalletService _walletService = WalletService();

  // Menu item definitions
  static const _menuItems = <_DrawerMenuItem>[
    _DrawerMenuItem(Icons.home_outlined, 'Home', '/home'),
    _DrawerMenuItem(Icons.shopping_bag_outlined, 'My Orders', '/orders'),
    _DrawerMenuItem(Icons.account_balance_wallet_outlined, 'Wallet', '/wallet'),
    _DrawerMenuItem(
      Icons.location_on_outlined,
      'Address Book',
      '/address-book',
    ),
    _DrawerMenuItem(Icons.store_outlined, 'Stores Near Me', '/stores-near-me'),
    _DrawerMenuItem(
      Icons.shopping_cart_outlined,
      'Cart',
      '/cart',
      showCartBadge: true,
    ),
    _DrawerMenuItem(Icons.person_outline, 'Profile', '/profile'),
    _DrawerMenuItem(Icons.help_outline, 'Help & Support', null),
  ];

  @override
  void initState() {
    super.initState();

    // Background decorative animation
    _bgController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    // Staggered items entrance
    _itemsController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _headerFade = CurvedAnimation(parent: _bgController, curve: Curves.easeOut);

    _bgController.forward();
    _itemsController.forward();
  }

  @override
  void dispose() {
    _bgController.dispose();
    _itemsController.dispose();
    super.dispose();
  }

  // Build a staggered slide+fade animation for each menu item
  Animation<double> _itemAnimation(int index) {
    final start = (index * 0.08).clamp(0.0, 0.6);
    final end = (start + 0.4).clamp(0.0, 1.0);
    return CurvedAnimation(
      parent: _itemsController,
      curve: Interval(start, end, curve: Curves.easeOutCubic),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              EcommerceTheme.primaryDark,
              EcommerceTheme.primary,
              EcommerceTheme.primaryDark.withValues(alpha: 0.95),
            ],
            stops: const [0.0, 0.5, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // Decorative glassmorphism circles
            ..._buildDecorativeCircles(),

            // Main content
            SafeArea(
              child: Column(
                children: [
                  // Profile header
                  FadeTransition(
                    opacity: _headerFade,
                    child: _buildProfileHeader(),
                  ),

                  const SizedBox(height: 8),

                  // Divider
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Divider(
                      color: Colors.white.withValues(alpha: 0.15),
                      thickness: 1,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Menu items
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      itemCount: _menuItems.length,
                      itemBuilder: (context, index) {
                        final item = _menuItems[index];
                        final anim = _itemAnimation(index);
                        return AnimatedBuilder(
                          animation: anim,
                          builder: (context, child) {
                            return Transform.translate(
                              offset: Offset(-40 * (1 - anim.value), 0),
                              child: Opacity(opacity: anim.value, child: child),
                            );
                          },
                          child: _buildMenuItem(item, index),
                        );
                      },
                    ),
                  ),

                  // Logout & version footer
                  FadeTransition(opacity: _headerFade, child: _buildFooter()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ───── Profile Header ─────
  Widget _buildProfileHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 8),
      child: Row(
        children: [
          // Animated avatar ring
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  EcommerceTheme.accent,
                  Colors.white.withValues(alpha: 0.6),
                  EcommerceTheme.accent,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: CircleAvatar(
              radius: 32,
              backgroundColor: EcommerceTheme.primaryDark,
              child: const Icon(Icons.person, size: 34, color: Colors.white),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'John Doe',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'john.doe@email.com',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.white60,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                // Wallet badge
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.account_balance_wallet,
                        color: Colors.white70,
                        size: 14,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '\$${_walletService.balance.toStringAsFixed(2)}',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ───── Menu Item Tile ─────
  Widget _buildMenuItem(_DrawerMenuItem item, int index) {
    final isCart = item.showCartBadge;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.pop(context); // close drawer
            if (item.route != null) {
              Navigator.pushNamed(context, item.route!);
            }
          },
          borderRadius: BorderRadius.circular(14),
          splashColor: Colors.white.withValues(alpha: 0.08),
          highlightColor: Colors.white.withValues(alpha: 0.05),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                // Icon container
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Center(
                        child: Icon(item.icon, color: Colors.white, size: 22),
                      ),
                      if (isCart && _cartManager.itemCount > 0)
                        Positioned(
                          top: -4,
                          right: -4,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Color(0xFFE8B4B8),
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              '${_cartManager.itemCount}',
                              style: GoogleFonts.poppins(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  item.label,
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                const Spacer(),
                Icon(
                  Icons.chevron_right,
                  color: Colors.white.withValues(alpha: 0.4),
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ───── Footer ─────
  Widget _buildFooter() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Column(
        children: [
          Divider(color: Colors.white.withValues(alpha: 0.15), thickness: 1),
          const SizedBox(height: 8),
          // Log Out
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/login');
              },
              borderRadius: BorderRadius.circular(14),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: Colors.red.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.logout,
                          color: Colors.redAccent,
                          size: 22,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      'Log Out',
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Colors.redAccent,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Furniture Shop v1.0',
            style: GoogleFonts.poppins(fontSize: 11, color: Colors.white30),
          ),
        ],
      ),
    );
  }

  // ───── Decorative glassmorphism circles ─────
  List<Widget> _buildDecorativeCircles() {
    return [
      Positioned(
        top: -40,
        right: -30,
        child: FadeTransition(
          opacity: _headerFade,
          child: Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.04),
            ),
          ),
        ),
      ),
      Positioned(
        top: 200,
        left: -50,
        child: FadeTransition(
          opacity: _headerFade,
          child: Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: EcommerceTheme.accent.withValues(alpha: 0.06),
            ),
          ),
        ),
      ),
      Positioned(
        bottom: 80,
        right: -20,
        child: FadeTransition(
          opacity: _headerFade,
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.03),
            ),
          ),
        ),
      ),
    ];
  }
}

// ───── Helper model ─────
class _DrawerMenuItem {
  final IconData icon;
  final String label;
  final String? route;
  final bool showCartBadge;

  const _DrawerMenuItem(
    this.icon,
    this.label,
    this.route, {
    this.showCartBadge = false,
  });
}

/// Convenience wrapper around [AnimatedBuilder] that also applies
/// slide + fade transform driven by a single [Animation].
class AnimatedBuilder extends StatelessWidget {
  final Animation<double> animation;
  final Widget Function(BuildContext context, Widget? child) builder;
  final Widget? child;

  const AnimatedBuilder({
    super.key,
    required this.animation,
    required this.builder,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder._wrap(animation, builder, child);
  }

  static Widget _wrap(
    Animation<double> animation,
    Widget Function(BuildContext, Widget?) builder,
    Widget? child,
  ) {
    return ListenableBuilder(
      listenable: animation,
      builder: (context, _) => builder(context, child),
    );
  }
}
