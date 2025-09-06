import 'package:bijoux.pro/Screens/CheckoutScreen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final cartProvider = context.watch<CartProvider>();
    final cartList = cartProvider.cartList;
    final selectedItems = cartProvider.selectedItems;
    final quantities = cartProvider.quantities;
    final totalPrice = cartProvider.totalPrice;
    return Scaffold(
      backgroundColor: const Color(0xFFF5E1D3),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5E1D3),
        elevation: 0,
        title: Text(
          "My cart",
          style: GoogleFonts.farsan(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.brown[600],
          ),
        ),
        centerTitle: true,
        leading: const Icon(Icons.settings, color: Colors.brown),
      ),
      body: cartList.isEmpty
          ? const Center(
              child: Text(
                "Your cart is empty",
                style: TextStyle(fontSize: 18, color: Colors.brown),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: cartList.length,
                    itemBuilder: (context, index) {
                      final product = cartList[index];
                      double price = double.tryParse(
                              product['price']!.replaceAll(RegExp(r'[^0-9.]'), '')) ??
                          0.0;
                      return Card(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20)),
                        margin: const EdgeInsets.only(bottom: 15),
                        elevation: 5,
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Row(
                            children: [
                              Checkbox(
                                value: selectedItems[index],
                                activeColor: Colors.brown,
                                onChanged: (val) {
                                  cartProvider.toggleItemSelected(index, val);
                                },
                              ),
                              const SizedBox(width: 5),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: Image.asset(
                                  product['image']!,
                                  width: 70,
                                  height: 70,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(width: 15),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product['name']!,
                                      style: const TextStyle(
                                          color: Colors.brown,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      "\$${(price * quantities[index]).toStringAsFixed(2)}",
                                      style: const TextStyle(
                                          color: Colors.black, fontSize: 14),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 4),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF5E1D3),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(),
                                      icon: const Icon(Icons.remove,
                                          color: Colors.brown, size: 14),
                                      onPressed: () {
                                        if (quantities[index] > 1) {
                                          cartProvider.updateQuantity(
                                              index, quantities[index] - 1);
                                        }
                                      },
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      quantities[index].toString(),
                                      style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.brown),
                                    ),
                                    const SizedBox(width: 4),
                                    IconButton(
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(),
                                      icon: const Icon(Icons.add,
                                          color: Colors.brown, size: 14),
                                      onPressed: () {
                                        cartProvider.updateQuantity(
                                            index, quantities[index] + 1);
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "\$${totalPrice.toStringAsFixed(2)}",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          final selectedProducts = cartList
                              .asMap()
                              .entries
                              .where((entry) => selectedItems[entry.key])
                              .map((entry) => {
                                    'name': entry.value['name'],
                                    'price': entry.value['price'],
                                    'quantity': quantities[entry.key],
                                    'image': entry.value['image'],
                                  })
                              .toList();
                          if (selectedProducts.isNotEmpty) {
                            Navigator.push(
                              context,
                             MaterialPageRoute(
  builder: (context) => const CheckoutScreen(),
),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                    "Please select at least one item to checkout."),
                              ),
                            );
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.brown,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            "Checkout",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFF5E1D3),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
