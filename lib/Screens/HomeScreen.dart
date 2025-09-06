import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/products_provider.dart';
import '../Screens/AboutScreen.dart';
import '../Screens/CartScreen.dart';
import '../Screens/LoginScreen.dart';
import '../Screens/favorites_screen.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  final bool isLoggedIn;
  const HomeScreen({super.key, this.isLoggedIn = false});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _pageIndex = 0;
  bool isLoggedIn = false;

  final GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();
  final TextEditingController searchController = TextEditingController();

  final List<String> carouselImages = [
    'images/222.jpg',
    'images/777.jpg',
    'images/333.jpg',
    'images/444.jpg',
  ];

  @override
  void initState() {
    super.initState();
    isLoggedIn = widget.isLoggedIn;
    if (isLoggedIn) _pageIndex = 2;
  }

  void onLoginSuccess() {
    setState(() {
      isLoggedIn = true;
      _pageIndex = 2;
    });
  }

  Widget drawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3)),
          ],
        ),
        child: Icon(icon, color: const Color(0xFFBFA58A), size: 22),
      ),
      title: Text(
        title,
        style: GoogleFonts.farsan(
          fontSize: 18,
          color: const Color(0xFF6B4F3E),
          fontWeight: FontWeight.w600,
        ),
      ),
      onTap: onTap,
    );
  }

  Widget _buildGrid(List<Map<String, dynamic>> products, {int? limit}) {
    final itemCount = (limit != null && products.length > limit) ? limit : products.length;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: itemCount,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.75,
      ),
      itemBuilder: (context, index) {
        return ProductCard(product: products[index]);
      },
    );
  }

  Widget profilePage() {
    final productsProvider = Provider.of<ProductsProvider>(context);
    return Scaffold(
      backgroundColor: const Color(0xFFF5E1D3),
      drawer: Drawer(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFFF8F0), Color(0xFFD8BFAA)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              drawerItem(Icons.settings, "Settings", () {}),
              drawerItem(Icons.stars, "Points", () {}),
              drawerItem(Icons.info, "About", () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutScreen()));
              }),
              const Divider(
                thickness: 1,
                color: Color(0xFFBFA58A),
                indent: 20,
                endIndent: 20,
              ),
              drawerItem(Icons.logout, "Logout", () {
                setState(() {
                  isLoggedIn = false;
                  _pageIndex = 0;
                });
                Navigator.pop(context);
              }),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Builder(
                    builder: (context) => IconButton(
                      icon: const Icon(Icons.person, size: 28, color: Colors.brown),
                      onPressed: () => Scaffold.of(context).openDrawer(),
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.qr_code_scanner, size: 28, color: Colors.brown),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                "New in the App",
                style: GoogleFonts.farsan(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.brown[700],
                ),
              ),
              const SizedBox(height: 15),
              _buildGrid(productsProvider.products, limit: 6),
            ],
          ),
        ),
      ),
    );
  }

  Widget homeContent() {
    final productsProvider = Provider.of<ProductsProvider>(context);
    final categories = productsProvider.categories;
    final filteredProducts = productsProvider.filteredProducts;

    return SingleChildScrollView(
      child: Column(
        children: [
          Stack(
            children: [
              CarouselSlider(
                options: CarouselOptions(
                  height: 350,
                  autoPlay: true,
                  viewportFraction: 1.0,
                  enlargeCenterPage: false,
                ),
                items: carouselImages.map((image) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      image,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  );
                }).toList(),
              ),
              Positioned(
                top: 10,
                left: 20,
                right: 20,
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: TextField(
                          controller: searchController,
                          onChanged: (value) =>
                              productsProvider.setSearchQuery(value),
                          decoration: const InputDecoration(
                            icon: Icon(Icons.search, color: Colors.brown),
                            hintText: 'Search',
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    InkWell(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const FavoritesScreen()),
                      ),
                      child: const Icon(Icons.favorite_border, color: Colors.black, size: 25),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 70,
                left: 0,
                right: 0,
                child: SizedBox(
                  height: 40,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      final isSelected =
                          productsProvider.selectedCategory == category;
                      return Padding(
                        padding: const EdgeInsets.only(right: 20),
                        child: InkWell(
                          onTap: () => productsProvider.selectCategory(category),
                          child: Center(
                            child: Text(
                              category,
                              style: GoogleFonts.farsan(
                                fontSize: 18,
                                color: isSelected
                                    ? Colors.amber
                                    : Colors.white.withOpacity(0.9),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildGrid(filteredProducts),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5E1D3),
      bottomNavigationBar: CurvedNavigationBar(
        key: _bottomNavigationKey,
        index: _pageIndex,
        height: 60.0,
        backgroundColor: const Color(0xFFF5E1D3),
        color: const Color(0xFFBFA58A),
        buttonBackgroundColor: const Color(0xFFBFA58A),
        animationDuration: const Duration(milliseconds: 300),
        animationCurve: Curves.easeInOut,
        items: const [
          Icon(Icons.home, size: 30, color: Colors.white),
          Icon(Icons.shopping_cart, size: 30, color: Colors.white),
          Icon(Icons.person, size: 30, color: Colors.white),
        ],
        onTap: (index) {
          setState(() {
            _pageIndex = index;
          });
        },
      ),
      body: SafeArea(
        child: _pageIndex == 0
            ? homeContent()
            : _pageIndex == 1
                ? const CartScreen()
                : isLoggedIn
                    ? profilePage()
                    : LoginScreen(onLoginSuccess: onLoginSuccess),
      ),
    );
  }
}
