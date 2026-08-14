import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../ecommerce_theme.dart';
import '../ecommerce_data.dart';
import '../cart_manager.dart';

class ProductDetailsScreen extends StatefulWidget {
  final Product product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int _selectedColorIndex = 0;
  int _selectedSizeIndex = 0;
  final CartManager _cartManager = CartManager();
  final int _currentImageIndex = 0;
  List<bool> _selectedAddOns = [];

  @override
  void initState() {
    super.initState();
    _cartManager.addListener(_onCartChanged);
    // Initialize add-ons selection
    if (widget.product.addOns != null) {
      _selectedAddOns = List.filled(widget.product.addOns!.length, false);
    }
  }

  @override
  void dispose() {
    _cartManager.removeListener(_onCartChanged);
    super.dispose();
  }

  void _onCartChanged() {
    setState(() {});
  }

  double get _totalPrice {
    double total = widget.product.price;
    if (widget.product.addOns != null) {
      for (int i = 0; i < widget.product.addOns!.length; i++) {
        if (_selectedAddOns.isNotEmpty &&
            i < _selectedAddOns.length &&
            _selectedAddOns[i]) {
          total += widget.product.addOns![i].price;
        }
      }
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Top: Large Product Image with overlay title
          Expanded(flex: 4, child: _buildProductImageSection()),
          // Bottom: Product Info Card (scrollable)
          Expanded(
            flex: 6,
            child: SingleChildScrollView(child: _buildProductInfoSection()),
          ),
        ],
      ),
      bottomNavigationBar: _buildAddToCartButton(),
    );
  }

  Widget _buildProductImageSection() {
    return Stack(
      children: [
        // Product Image - Full width with rounded bottom corners
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(40),
              bottomRight: Radius.circular(40),
            ),
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(40),
              bottomRight: Radius.circular(40),
            ),
            child: Image.asset(
              widget.product.imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Center(
                  child: Icon(
                    Icons.chair_outlined,
                    size: 150,
                    color: Colors.grey[400],
                  ),
                );
              },
            ),
          ),
        ),

        // Top overlay: Back button and Title
        Positioned(
          top: MediaQuery.of(context).padding.top + 10,
          left: 20,
          right: 20,
          child: Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.3),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.chevron_left,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  widget.product.name,
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        // Cart Interest Badge (Social Proof)
        if (widget.product.cartInterest > 0)
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            right: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.orange.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.local_fire_department,
                    color: Colors.white,
                    size: 16,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${widget.product.cartInterest} added today',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),

        // Bottom: Page indicators
        Positioned(
          bottom: 20,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(4, (index) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: _currentImageIndex == index
                      ? EcommerceTheme.primary
                      : Colors.grey[400],
                  shape: BoxShape.circle,
                ),
              );
            }),
          ),
        ),
      ],
    );
  }

  Widget _buildProductInfoSection() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Name and Price Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  widget.product.name,
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: EcommerceTheme.textDark,
                  ),
                ),
              ),
              Text(
                '\$${widget.product.price.toInt()}',
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: EcommerceTheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Description
          Text(
            widget.product.description,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: EcommerceTheme.textMuted,
              height: 1.5,
            ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 20),

          // Size Selector (if available)
          if (widget.product.sizes.isNotEmpty) ...[
            Text(
              'Select Size',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: EcommerceTheme.textDark,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: List.generate(widget.product.sizes.length, (index) {
                final isSelected = _selectedSizeIndex == index;
                return GestureDetector(
                  onTap: () => setState(() => _selectedSizeIndex = index),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? EcommerceTheme.primary
                          : EcommerceTheme.surface,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: isSelected
                            ? EcommerceTheme.primary
                            : EcommerceTheme.textMuted.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Text(
                      widget.product.sizes[index],
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: isSelected
                            ? Colors.white
                            : EcommerceTheme.textDark,
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 20),
          ],

          // Color Selector
          if (widget.product.colors.isNotEmpty) ...[
            Text(
              'Choose Color',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: EcommerceTheme.textDark,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: List.generate(widget.product.colors.length, (index) {
                final isSelected = _selectedColorIndex == index;
                return GestureDetector(
                  onTap: () => setState(() => _selectedColorIndex = index),
                  child: Container(
                    margin: const EdgeInsets.only(right: 12),
                    child: Column(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Color(widget.product.colors[index]),
                            shape: BoxShape.circle,
                            border: isSelected
                                ? Border.all(
                                    color: EcommerceTheme.textDark,
                                    width: 3,
                                  )
                                : null,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                        ),
                        if (widget.product.colorNames.isNotEmpty &&
                            index < widget.product.colorNames.length)
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              widget.product.colorNames[index],
                              style: GoogleFonts.poppins(
                                fontSize: 10,
                                color: EcommerceTheme.textMuted,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 20),
          ],

          // Add-ons Section
          if (widget.product.addOns != null &&
              widget.product.addOns!.isNotEmpty) ...[
            Text(
              'Add-ons',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: EcommerceTheme.textDark,
              ),
            ),
            const SizedBox(height: 12),
            ...List.generate(widget.product.addOns!.length, (index) {
              final addOn = widget.product.addOns![index];
              final isSelected =
                  _selectedAddOns.isNotEmpty &&
                  index < _selectedAddOns.length &&
                  _selectedAddOns[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                child: CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  value: isSelected,
                  onChanged: (value) {
                    setState(() {
                      if (index < _selectedAddOns.length) {
                        _selectedAddOns[index] = value ?? false;
                      }
                    });
                  },
                  title: Text(
                    addOn.name,
                    style: GoogleFonts.poppins(fontSize: 14),
                  ),
                  secondary: Text(
                    '+\$${addOn.price.toStringAsFixed(2)}',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: EcommerceTheme.primary,
                    ),
                  ),
                  activeColor: EcommerceTheme.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              );
            }),
            const SizedBox(height: 10),
          ],

          // File Upload (for customization)
          if (widget.product.allowFileUpload) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: EcommerceTheme.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: EcommerceTheme.primary.withValues(alpha: 0.3),
                  style: BorderStyle.solid,
                ),
              ),
              child: Row(
                children: [
                  Icon(Icons.upload_file, color: EcommerceTheme.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Upload Custom Design',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          'PDF, PNG, JPG (max 10MB)',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: EcommerceTheme.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('File picker would open here'),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: EcommerceTheme.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                    ),
                    child: const Text('Choose File'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],

          const SizedBox(height: 80), // Padding for bottom button
        ],
      ),
    );
  }

  Widget _buildAddToCartButton() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Container(
          width: double.infinity,
          height: 56,
          decoration: BoxDecoration(
            color: EcommerceTheme.primaryDark,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(30),
              onTap: () {
                final selectedColor = widget.product.colors.isNotEmpty
                    ? widget.product.colors[_selectedColorIndex]
                    : 0xFF4A6572;
                _cartManager.addItem(widget.product, selectedColor);
                setState(() {});
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${widget.product.name} added to cart'),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                );
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.shopping_cart,
                    color: Colors.white,
                    size: 22,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Add to cart  •  \$${_totalPrice.toStringAsFixed(2)}',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 16),
                  if (_cartManager.itemCount > 0)
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${_cartManager.itemCount}',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
