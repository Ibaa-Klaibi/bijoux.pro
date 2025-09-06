import 'package:flutter/material.dart';
import 'package:country_picker/country_picker.dart';

class CheckoutProvider extends ChangeNotifier {
  int currentStep = 0;
  bool showAllProducts = false;

  
  final fullNameController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  Country? selectedCountry;

  String paymentMethod = '';
  final cardNumberController = TextEditingController();
  final expiryController = TextEditingController();
  final cvvController = TextEditingController();
  bool saveCard = false;
  void setCountry(Country country) {
    selectedCountry = country;
    notifyListeners();
  }

  void setPaymentMethod(String method) {
    paymentMethod = method;
    notifyListeners();
  }

  void toggleShowAllProducts() {
    showAllProducts = !showAllProducts;
    notifyListeners();
  }

  void toggleSaveCard() {
    saveCard = !saveCard;
    notifyListeners();
  }

  void nextStep(BuildContext context) {
    if (currentStep < 2) {
      currentStep++;
      notifyListeners();
    } else {
      showDialog(
        context: context,
        builder: (_) => const AlertDialog(
          title: Text('Order Placed'),
          content: Text('Your order has been placed successfully!'),
        ),
      );
    }
  }
@override
void dispose() {
  fullNameController.dispose();
  phoneController.dispose();
  addressController.dispose();
  cardNumberController.dispose();
  expiryController.dispose();
  cvvController.dispose();
  super.dispose();
}

  void previousStep() {
    if (currentStep > 0) {
      currentStep--;
      notifyListeners();
    }
  }
}
