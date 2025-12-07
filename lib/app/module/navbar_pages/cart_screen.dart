import 'package:flutter/material.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("cart Screen")),
      body: const Center(
        child: Text("Cart Screen Content Here", style: TextStyle(fontSize: 18)),
      ),
    );
  }
}
