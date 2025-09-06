import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/splash_screen.dart';
import 'providers/cart_provider.dart';
import 'providers/favorites_provider.dart';
import 'providers/products_provider.dart';
import 'providers/checkout_provider.dart';

void main() {
  runApp(const BijouxApp());
}

class BijouxApp extends StatelessWidget {
  const BijouxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
        ChangeNotifierProvider(create: (_) => ProductsProvider()),
        ChangeNotifierProvider(create: (_) => CheckoutProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Bijoux',
        theme: ThemeData(
          primarySwatch: Colors.brown,
          fontFamily: 'Ibarra Real Nova',
        ),
        home: const SplashScreen(),
      ),
    );
  }
}
