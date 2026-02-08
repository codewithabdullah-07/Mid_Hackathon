import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

import 'package:food_couriers/splash.dart';

// Define CartProvider if not already defined elsewhere
class CartProvider extends ChangeNotifier {
  // Add your cart logic here
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Splash(), debugShowCheckedModeBanner: false);
  }
}
