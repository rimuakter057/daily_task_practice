import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/routes/routes_path.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<String> productsList = const [
    "Laptop",
    "Smartphone",
    "Headphone",
    "Keyboard",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Screen")),
      body: ListView.builder(
        itemCount: productsList.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(productsList[index]),
            onTap: () {
              context.push(
                RoutesPaths.productDetails,
                extra: productsList[index],
              );
            },
          );
        },
      ),
    );
  }
}
