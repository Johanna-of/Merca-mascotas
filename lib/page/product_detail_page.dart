import 'package:flutter/material.dart';
import '../models/product_model.dart';
import 'package:url_launcher/url_launcher.dart';

class ProductDetailPage extends StatelessWidget {
  final Product product;

  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    // Formateador de precios para reutilizar
    String formatPrice(double price) {
      return price.toStringAsFixed(0).replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.');
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalles del producto', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // --- Galería de Imágenes ---
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  product.imagePaths.first,
                  fit: BoxFit.cover,
                  height: 300,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 300,
                    color: Colors.grey[200],
                    child: const Center(child: Icon(Icons.image_not_supported, size: 50)),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // --- Nombre del Producto ---
              Text(
                product.name,
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              // --- Precio ---
              Text(
                '\$${formatPrice(product.price)}',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 178, 62, 101),
                ),
              ),
              const SizedBox(height: 24),
              
              const Divider(),

              // --- Descripción ---
              const SizedBox(height: 16),
              const Text(
                'Descripción',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),

              Text(
                product.description,
                style: const TextStyle(fontSize: 16, height: 1.5),
              ),
              

                // --- medidas ---
                const SizedBox(height: 32),
                const Text(
                  'Medidas',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
              const SizedBox(height: 8),
                
                
              Text(
                product.medidas,
                style: const TextStyle(fontSize: 16, height: 1.5),
              ),
              const SizedBox(height: 32),

                // --- incluye ---
                const Text(
                  'Incluye',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
              Text(
                product.incluye,
                style: const TextStyle(fontSize: 16, height: 1.5),
                
              ),
              const SizedBox(height: 32),

                // --- materiales ---
                const Text(
                  'Materiales',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
              Text(
                product.materiales,
                style: const TextStyle(fontSize: 16, height: 1.5),
              ),
              const SizedBox(height: 32),

                // --- color ---
                const Text(
                  'Color',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
              Text(
                product.color,
                style: const TextStyle(fontSize: 16, height: 1.5),
              ),
             const SizedBox(height: 32),

              // --- Botones de compra ---
              ElevatedButton.icon(
                onPressed: () async{
                  // Lógica para whatsapp
                  const String phone = '573176450077';
                  String message ='Hola, estoy interesado en el producto ${product.name}';
                  final Uri whatsappUrl = Uri.parse('https://wa.me/$phone?text=${Uri.encodeComponent(message)}'
                  );

              // Usamos launchUrl y verificamos si se puede lanzar para evitar errores
    if (await canLaunchUrl(whatsappUrl)) {
      await launchUrl(whatsappUrl, mode: LaunchMode.externalApplication);
    } else {
      // Opcional: Muestra un error si no se puede abrir WhatsApp
      // por ejemplo, con un SnackBar.
      print('No se pudo abrir WhatsApp.'); 
    }
              
                },
                icon: const Icon(Icons.message),
                label: const Text('Consultar por whatsapp'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 46, 199, 74),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: () async{
                  // Lógica para mercado libre
                //Define la URL de tu producto o perfil
    final Uri mercadoLibreUrl = Uri.parse(
      'https://articulo.mercadolibre.com.co/MCO-889672988#origin=share&sid=share&action=whatsapp' 
    );

    // 2. Lanza la URL (el código es el mismo que para WhatsApp)
    if (await canLaunchUrl(mercadoLibreUrl)) {
      await launchUrl(mercadoLibreUrl, mode: LaunchMode.externalApplication);
    } else {
      // Opcional: Muestra un error si no se puede abrir el enlace
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No se pudo abrir el enlace de Mercado Libre.'),
          ),
        );
      }
    }
                },
                icon: const Icon(Icons.inbox),
                label: const Text('Comprar por mercado libre'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 48, 24, 230),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: () {
                  // Lógica para whatsapp
                },
                icon: const Icon(Icons.shopping_cart),
                label: const Text('Agregar al carrito'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 236, 242, 53),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
