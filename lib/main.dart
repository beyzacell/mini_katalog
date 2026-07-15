import 'package:flutter/material.dart';
import 'state/cart_state.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(
    CartProvider(
      notifier: CartManager(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Katalog',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF5E3A),
          primary: const Color(0xFF1E1F20),
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
