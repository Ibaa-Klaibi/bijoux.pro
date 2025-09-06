import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../providers/checkout_provider.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/services.dart';
class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CheckoutProvider(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF5E1D3),
        appBar: AppBar(
          backgroundColor: const Color(0xFFF5E1D3),
          elevation: 0,
          centerTitle: true,
          title: Text(
            'Checkout',
            style: GoogleFonts.farsan(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.brown[600],
            ),
          ),
        ),
        body: const CheckoutBody(),
      ),
    );
  }
}
class CheckoutBody extends StatelessWidget {
  const CheckoutBody({super.key});

  @override
  Widget build(BuildContext context) {
    final checkoutProvider = context.watch<CheckoutProvider>();
    final cartProvider = context.watch<CartProvider>();

    // Prepare selected products for review
    final selectedProducts = [];
    for (int i = 0; i < cartProvider.cartList.length; i++) {
      if (cartProvider.selectedItems[i]) {
        final product = Map<String, dynamic>.from(cartProvider.cartList[i]);
        product['quantity'] = cartProvider.quantities[i];
        selectedProducts.add(product);
      }
    }
    return Center(
      child: Container(
        padding: const EdgeInsets.all(20),
        constraints: const BoxConstraints(maxWidth: 500),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStepCircle(checkoutProvider.currentStep, 0, 'Delivery'),
                Expanded(child: Divider(color: Colors.brown[200], thickness: 2)),
                _buildStepCircle(checkoutProvider.currentStep, 1, 'Payment'),
                Expanded(child: Divider(color: Colors.brown[200], thickness: 2)),
                _buildStepCircle(checkoutProvider.currentStep, 2, 'Review'),
              ],
            ),
            const SizedBox(height: 25),
            Expanded(
              child: SingleChildScrollView(
                child: _buildCurrentStep(context, selectedProducts, cartProvider),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (checkoutProvider.currentStep > 0)
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.brown,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    ),
                    onPressed: checkoutProvider.previousStep,
                    child: const Text('Back', style: TextStyle(color: Colors.white)),
                  ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.brown,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  ),
                  onPressed: () {
                    if (checkoutProvider.currentStep == 0 &&
                        !_validateDeliveryStep(context)) return;
                    if (checkoutProvider.currentStep == 1 &&
                        !_validatePaymentStep(context)) return;

                    checkoutProvider.nextStep(context);
                  },
                  child: Text(
                    checkoutProvider.currentStep < 2 ? 'Next' : 'Place Order',
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildStepCircle(int currentStep, int step, String title) {
    bool done = currentStep > step;
    bool active = currentStep == step;
    return Column(
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: done || active ? Colors.brown : Colors.brown[100],
          child: Text('${step + 1}', style: const TextStyle(color: Colors.white)),
        ),
        const SizedBox(height: 5),
        Text(title, style: TextStyle(color: Colors.brown[700], fontWeight: FontWeight.bold)),
      ],
    );
  }
  Widget _buildCurrentStep(BuildContext context, List selectedProducts, CartProvider cartProvider) {
    final checkoutProvider = context.watch<CheckoutProvider>();
    switch (checkoutProvider.currentStep) {
      case 0:
        return _buildDeliveryStep(context);
      case 1:
        return _buildPaymentStep(context);
      case 2:
        return _buildReviewStep(context, selectedProducts, cartProvider);
      default:
        return const SizedBox.shrink();
    }
  }
  bool _validateDeliveryStep(BuildContext context) {
    final provider = context.read<CheckoutProvider>();
    if (provider.fullNameController.text.isEmpty ||
        !RegExp(r'^[a-zA-Z\s]+$').hasMatch(provider.fullNameController.text)) {
      _showError(context, "Please enter a valid full name (letters only).");
      return false;
    }
    if (provider.phoneController.text.isEmpty ||
        !RegExp(r'^[0-9]+$').hasMatch(provider.phoneController.text)) {
      _showError(context, "Please enter a valid phone number (numbers only).");
      return false;
    }
    if (provider.addressController.text.isEmpty) {
      _showError(context, "Please enter your delivery address.");
      return false;
    }
    if (provider.selectedCountry == null) {
      _showError(context, "Please select your country.");
      return false;
    }
    return true;
  }
  bool _validatePaymentStep(BuildContext context) {
    final provider = context.read<CheckoutProvider>();
    if (provider.paymentMethod.isEmpty) {
      _showError(context, "Please select a payment method.");
      return false;
    }
    if (!RegExp(r'^[0-9]{16}$').hasMatch(provider.cardNumberController.text)) {
      _showError(context, "Card number must be 16 digits.");
      return false;
    }
    if (!RegExp(r'^(0[1-9]|1[0-2])\/[0-9]{2}$')
        .hasMatch(provider.expiryController.text)) {
      _showError(context, "Expiry date must be in MM/YY format.");
      return false;
    }
    if (!RegExp(r'^[0-9]{3}$').hasMatch(provider.cvvController.text)) {
      _showError(context, "CVV must be 3 digits.");
      return false;
    }
    return true;
  }
  void _showError(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }
  Widget _buildDeliveryStep(BuildContext context) {
    final provider = context.watch<CheckoutProvider>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: provider.fullNameController,
          keyboardType: TextInputType.name,
          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]'))],
          decoration: InputDecoration(
            labelText: 'Full Name',
            hintText: 'Enter your full name',
            prefixIcon: const Icon(Icons.person, color: Colors.brown),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 15),
        TextField(
          controller: provider.phoneController,
          keyboardType: TextInputType.phone,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(
            labelText: 'Phone Number',
            hintText: 'Enter your phone number',
            prefixIcon: const Icon(Icons.phone, color: Colors.brown),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 15),
        GestureDetector(
          onTap: () => showCountryPicker(
            context: context,
            showPhoneCode: true,
            onSelect: (Country country) => provider.setCountry(country),
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.brown),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  provider.selectedCountry != null
                      ? '${provider.selectedCountry!.name} (+${provider.selectedCountry!.phoneCode})'
                      : 'Select Country',
                  style: const TextStyle(color: Colors.brown),
                ),
                const Icon(Icons.arrow_drop_down, color: Colors.brown),
              ],
            ),
          ),
        ),
        const SizedBox(height: 15),
        TextField(
          controller: provider.addressController,
          keyboardType: TextInputType.streetAddress,
          decoration: InputDecoration(
            labelText: 'Address',
            hintText: 'Enter your delivery address',
            prefixIcon: const Icon(Icons.home, color: Colors.brown),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
      ],
    );
  }
  Widget _buildPaymentStep(BuildContext context) {
    final provider = context.watch<CheckoutProvider>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text('Select Payment Method', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.brown)),
        const SizedBox(height: 10),
        Row(
          children: [
            _buildPaymentOption(context, 'Visa', 'images/visa.png'),
            const SizedBox(width: 20),
            _buildPaymentOption(context, 'MasterCard', 'images/mastercard.png'),
          ],
        ),
        const SizedBox(height: 15),
        TextField(
          controller: provider.cardNumberController,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          maxLength: 16,
          decoration: InputDecoration(
            counterText: "",
            labelText: 'Card Number',
            hintText: '16-digit card number',
            prefixIcon: const Icon(Icons.credit_card, color: Colors.brown),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 15),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: provider.expiryController,
                keyboardType: TextInputType.datetime,
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9/]'))],
                decoration: InputDecoration(
                  labelText: 'Expiry Date',
                  hintText: 'MM/YY',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: provider.cvvController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                maxLength: 3,
                obscureText: true,
                decoration: InputDecoration(
                  counterText: "",
                  labelText: 'CVV',
                  hintText: '3 digits',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
  Widget _buildPaymentOption(BuildContext context, String method, String assetPath) {
    final provider = context.watch<CheckoutProvider>();
    bool selected = provider.paymentMethod == method;
    return GestureDetector(
      onTap: () => provider.setPaymentMethod(method),
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          border: Border.all(color: selected ? Colors.brown : Colors.transparent, width: 2),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Image.asset(assetPath, width: 50),
      ),
    );
  }
  Widget _buildReviewStep(BuildContext context, List selectedProducts, CartProvider cartProvider) {
    final provider = context.watch<CheckoutProvider>();
    int displayCount = provider.showAllProducts ? selectedProducts.length : 3;
    bool needToggle = selectedProducts.length > 3;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text('Order Summary', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.brown)),
        const SizedBox(height: 10),
        ...selectedProducts.take(displayCount).map((product) {
          double price = double.tryParse(product['price'].replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0.0;
          int quantity = product['quantity'];
          return Container(
            margin: const EdgeInsets.symmetric(vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [BoxShadow(color: Colors.brown.withOpacity(0.2), blurRadius: 4, offset: const Offset(0, 2))],
            ),
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(product['image'], width: 50, height: 50, fit: BoxFit.cover),
              ),
              title: Text(product['name'], style: const TextStyle(color: Colors.brown)),
              subtitle: Text('Quantity: $quantity'),
              trailing: Text('\$${(price * quantity).toStringAsFixed(2)}', style: const TextStyle(color: Colors.brown)),
            ),
          );
        }),
        if (needToggle)
          TextButton(
            onPressed: () => provider.toggleShowAllProducts(),
            child: Text(provider.showAllProducts ? 'Show Less' : 'View All', style: const TextStyle(color: Colors.brown)),
          ),
        const Divider(color: Colors.brown, thickness: 1),
        Text('Total: \$${cartProvider.totalPrice.toStringAsFixed(2)}',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.brown)),
      ],
    );
  }
}
