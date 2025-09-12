import 'package:flutter/material.dart';

class ProductDetailsScreen extends StatelessWidget {
  final String productName;

  const ProductDetailsScreen({super.key, required this.productName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Product Details")),
      body: Center(
        child: Text(
          "You selected: $productName",
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
