import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../ecommerce_theme.dart';
import '../cart_manager.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _currentStep = 0;
  final CartManager _cartManager = CartManager();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: EcommerceTheme.background,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Progress Steps
                  _buildProgressSteps(),
                  const SizedBox(height: 32),
                  // Step Content
                  if (_currentStep == 0) _buildShippingForm(),
                  if (_currentStep == 1) _buildPaymentForm(),
                  if (_currentStep == 2) _buildOrderSummary(),
                ],
              ),
            ),
          ),
          _buildBottomButton(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 8,
        left: 16,
        right: 16,
        bottom: 16,
      ),
      decoration: const BoxDecoration(
        color: EcommerceTheme.primaryDark,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.chevron_left, color: Colors.white, size: 30),
          ),
          Expanded(
            child: Center(
              child: Text(
                'Checkout',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _buildProgressSteps() {
    final steps = ['Shipping', 'Payment', 'Review'];
    return Row(
      children: List.generate(steps.length, (index) {
        final isActive = index <= _currentStep;
        final isLast = index == steps.length - 1;
        return Expanded(
          child: Row(
            children: [
              Column(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: isActive
                          ? EcommerceTheme.primary
                          : EcommerceTheme.accentLight,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: isActive && index < _currentStep
                          ? const Icon(
                              Icons.check,
                              color: Colors.white,
                              size: 18,
                            )
                          : Text(
                              '${index + 1}',
                              style: GoogleFonts.poppins(
                                color: isActive
                                    ? Colors.white
                                    : EcommerceTheme.textMuted,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    steps[index],
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: isActive
                          ? EcommerceTheme.primary
                          : EcommerceTheme.textMuted,
                    ),
                  ),
                ],
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    height: 2,
                    margin: const EdgeInsets.only(bottom: 20),
                    color: isActive
                        ? EcommerceTheme.primary
                        : EcommerceTheme.accentLight,
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildShippingForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Shipping Address', style: EcommerceTheme.headingMedium),
        const SizedBox(height: 20),
        _buildTextField('Full Name', Icons.person_outline),
        _buildTextField('Address', Icons.location_on_outlined),
        Row(
          children: [
            Expanded(child: _buildTextField('City', Icons.location_city)),
            const SizedBox(width: 16),
            Expanded(
              child: _buildTextField('Zip Code', Icons.pin_drop_outlined),
            ),
          ],
        ),
        _buildTextField('Phone', Icons.phone_outlined),
      ],
    );
  }

  Widget _buildPaymentForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Payment Method', style: EcommerceTheme.headingMedium),
        const SizedBox(height: 20),
        _buildPaymentOption('Credit Card', Icons.credit_card, true),
        _buildPaymentOption(
          'PayPal',
          Icons.account_balance_wallet_outlined,
          false,
        ),
        _buildPaymentOption('Apple Pay', Icons.apple, false),
        const SizedBox(height: 24),
        _buildTextField('Card Number', Icons.credit_card),
        Row(
          children: [
            Expanded(child: _buildTextField('Expiry', Icons.calendar_today)),
            const SizedBox(width: 16),
            Expanded(child: _buildTextField('CVV', Icons.lock_outline)),
          ],
        ),
      ],
    );
  }

  Widget _buildPaymentOption(String title, IconData icon, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isSelected ? EcommerceTheme.primary : Colors.transparent,
          width: 2,
        ),
        boxShadow: [EcommerceTheme.cardShadow],
      ),
      child: Row(
        children: [
          Icon(icon, color: EcommerceTheme.primary),
          const SizedBox(width: 16),
          Text(title, style: EcommerceTheme.bodyLarge),
          const Spacer(),
          if (isSelected)
            const Icon(Icons.check_circle, color: EcommerceTheme.primary),
        ],
      ),
    );
  }

  Widget _buildOrderSummary() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Order Summary', style: EcommerceTheme.headingMedium),
        const SizedBox(height: 20),

        // Order Items List from CartManager
        ..._cartManager.items.map(
          (item) => Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [EcommerceTheme.cardShadow],
            ),
            child: Row(
              children: [
                // Product Image
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: EcommerceTheme.accentLight,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      item.product.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.chair_outlined,
                          color: EcommerceTheme.primary,
                          size: 30,
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // Product Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.product.name,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: EcommerceTheme.textDark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Text(
                            'Color:',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: EcommerceTheme.textMuted,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            width: 16,
                            height: 16,
                            decoration: BoxDecoration(
                              color: Color(item.selectedColor),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.grey.shade300,
                                width: 1,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'Qty: ${item.quantity}',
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
                // Price
                Text(
                  '\$${(item.product.price * item.quantity).toStringAsFixed(0)}',
                  style: EcommerceTheme.priceStyle,
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Price Summary
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [EcommerceTheme.cardShadow],
          ),
          child: Column(
            children: [
              _buildSummaryRow(
                'Subtotal',
                '\$${_cartManager.subtotal.toStringAsFixed(2)}',
              ),
              _buildSummaryRow(
                'Shipping',
                '\$${_cartManager.shipping.toStringAsFixed(2)}',
              ),
              _buildSummaryRow(
                'Tax',
                '\$${_cartManager.tax.toStringAsFixed(2)}',
              ),
              const Divider(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total', style: EcommerceTheme.headingMedium),
                  Text(
                    '\$${_cartManager.total.toStringAsFixed(2)}',
                    style: EcommerceTheme.priceLarge,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: EcommerceTheme.accentLight,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.local_shipping_outlined,
                color: EcommerceTheme.primary,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Estimated Delivery', style: EcommerceTheme.bodyLarge),
                    Text('3-5 Business Days', style: EcommerceTheme.bodyMedium),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: EcommerceTheme.bodyMedium),
          Text(value, style: EcommerceTheme.priceStyle),
        ],
      ),
    );
  }

  Widget _buildTextField(String label, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: TextField(
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: EcommerceTheme.primary),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              color: EcommerceTheme.primary,
              width: 2,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomButton() {
    final buttonText = _currentStep == 2 ? 'Place Order' : 'Continue';
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: () {
              if (_currentStep < 2) {
                setState(() => _currentStep++);
              } else {
                _showOrderConfirmation();
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: EcommerceTheme.primaryDark,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: Text(
              buttonText,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showOrderConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: EcommerceTheme.accentLight,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check,
                size: 48,
                color: EcommerceTheme.primary,
              ),
            ),
            const SizedBox(height: 24),
            Text('Order Placed!', style: EcommerceTheme.headingMedium),
            const SizedBox(height: 8),
            Text(
              'Your order has been placed successfully.',
              textAlign: TextAlign.center,
              style: EcommerceTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: EcommerceTheme.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text(
                  'Continue Shopping',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
