import 'package:flutter/material.dart';

class Ex3 extends StatelessWidget {
  const Ex3({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Column(
          children: [
            
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.all(20),
              child: const Text(
                "Products",
                style: TextStyle(
                    color: Colors.black,
                    decoration: TextDecoration.none,
                    fontSize: 24,
                    fontWeight: FontWeight.bold),
              ),
            ),
            
            Expanded(
              child: Container(
                width: double.infinity, 
                color: Colors.blue, 
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(40),
                    child: Column(
                      children: [
                        ProductCard(product: Product.dart),
                        const SizedBox(height: 20),
                        ProductCard(product: Product.flutter),
                        const SizedBox(height: 20),
                        ProductCard(product: Product.firebase),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum Product {
  dart(
    name: 'Dart',
    description: 'the best object language',
    imagePath: 'assets/ex3/dart.png',
  ),
  flutter(
    name: 'Flutter',
    description: 'the best mobile wider library',
    imagePath: 'assets/ex3/flutter.png',
  ),
  firebase(
    name: 'Firebase',
    description: 'the best cloud database',
    imagePath: 'assets/ex3/firebase.png',
  );

  final String name;
  final String description;
  final String imagePath;

  const Product({
    required this.name,
    required this.description,
    required this.imagePath,
  });
}

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity, 
      margin: const EdgeInsetsDirectional.symmetric(horizontal: 0, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              product.imagePath,
              width: 100,
              height: 100,
            ),
            const SizedBox(height: 16),
            Text(
              product.name,
              style: const TextStyle(
                  color: Colors.black,
                  decoration: TextDecoration.none,
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              product.description,
              style: const TextStyle(
                  color: Colors.black54,
                  decoration: TextDecoration.none,
                  fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}