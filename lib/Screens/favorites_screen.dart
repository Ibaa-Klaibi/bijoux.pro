import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_provider.dart';
import '../providers/cart_provider.dart';
import 'CartScreen.dart';
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final favoritesProvider = context.watch<FavoritesProvider>();
    final cartProvider = context.read<CartProvider>();
    final favoriteList = favoritesProvider.favoriteList;

    return Scaffold(
      backgroundColor: const Color(0xFFF5E1D3),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5E1D3),
        elevation: 0,
        title: Text(
          "My Favorites",
          style: GoogleFonts.farsan(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.brown[600],
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart, color: Colors.brown),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CartScreen()),
              );
            },
          ),
        ],
      ),
      body: favoriteList.isEmpty
          ? Center(
              child: Text(
                "No favorites yet",
                style: GoogleFonts.farsan(
                  fontSize: 20,
                  color: Colors.brown[400],
                ),
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: favoriteList.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.7,
              ),
              itemBuilder: (context, index) {
                final product = favoriteList[index];
                final isFavorite = favoritesProvider.isFavorite(product);

                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Stack(
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(20),
                              ),
                              child: Image.asset(
                                product['image']!,
                                fit: BoxFit.cover,
                                width: double.infinity,
                              ),
                            ),
                            Positioned(
                              top: 8,
                              right: 8,
                              child: GestureDetector(
                                onTap: () {
                                  cartProvider.addToCart(product);
                                  cartProvider.animateCartIcon(product['name']!);
                                },
                                child: AnimatedScale(
                                  scale: cartProvider.getScale(product['name']!),
                                  duration: const Duration(milliseconds: 150),
                                  child: CircleAvatar(
                                    radius: 18,
                                    backgroundColor: Colors.white.withOpacity(0.8),
                                    child: const Icon(
                                      Icons.shopping_cart,
                                      color: Colors.brown,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 8,
                              right: 8,
                              child: InkWell(
                                onTap: () {
                                  if (isFavorite) {
                                    favoritesProvider.removeFromFavorites(product);
                                  } else {
                                    favoritesProvider.addToFavorites(product);
                                  }
                                },
                                child: CircleAvatar(
                                  radius: 18,
                                  backgroundColor: Colors.white.withOpacity(0.8),
                                  child: Icon(
                                    isFavorite ? Icons.favorite : Icons.favorite_border,
                                    color: isFavorite ? Colors.red : Colors.grey,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product['name']!,
                              style: GoogleFonts.farsan(
                                fontSize: 16,
                                color: Colors.brown[700],
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              product['price']!,
                              style: GoogleFonts.farsan(
                                fontSize: 14,
                                color: Colors.green[700],
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}