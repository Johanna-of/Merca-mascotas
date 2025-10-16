import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/product_service.dart';
import '../widgets/product_card.dart'; // Moveremos el ProductCard a su propio archivo en el siguiente paso

class ProductListPage extends StatelessWidget {
  final String categoryName;

  const ProductListPage({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    
    final List<Product> categoryProducts = ProductService().getProductsByCategory(categoryName);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 16.0, left: 16.0, bottom: 8.0),
              child: Text(
                'Sección $categoryName', // <-- ¡Este título ahora es dinámico!
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            
            // Grid de productos que se construye dinámicamente
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.7, // Ajusta la proporción de la tarjeta
                ),
                itemCount: categoryProducts.length, // <-- El número de items es dinámico
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final product = categoryProducts[index];
                  // Le pasamos el objeto 'product' completo a la tarjeta
                  return ProductCard(product: product); 
                },
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
