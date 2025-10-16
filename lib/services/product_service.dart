import '../models/product_model.dart';

class ProductService {
  // Esta es una lista temporal. cambio base datos
  final List<Product> _products = const [
    // --- Productos de Aves ---
    Product(
      id: 'ave001',
      name: 'Jaula para aves',
      price: 650000,
      description: 'Una espaciosa y segura jaula para tus aves, con múltiples perchas y comederos.',
      imagePaths: ['assets/jaula_grande.jpg', 'assets/detalle_jaula1.jpg'],
      category: 'Aves',
      medidas: '80x50x70 cm',
      incluye: 'Perchas, comederos, bebederos',
      materiales: 'Metal recubierto, plástico',
      color: 'Blanco con detalles verdes',
    ),
    Product(
      id: 'ave002',
      name: 'Jaula sencilla',
      price: 200000,
      description: 'Ideal para aves pequeñas. Diseño clásico y fácil de limpiar.',
      imagePaths: ['assets/jaula_Sencilla.jpg'],
      category: 'Aves',
      medidas: '60x40x50 cm',
      incluye: 'Perchas, comederos',
      materiales: 'Metal recubierto, plástico',
      color: 'Blanco',
    ),
    Product(
      id: 'ave003',
      name: 'Gallinero',
      price: 2100000,
      description: 'Gallinero de madera resistente, con nidos y área de patio protegida.',
      imagePaths: ['assets/gallinero.jpg'],
      category: 'Aves',
      medidas: '150x100x120 cm',
      incluye: 'Nidos, área de patio',
      materiales: 'Madera tratada, malla metálica',
      color: 'Madera natural',
    ),
    Product(
      id: 'ave004',
      name: 'Gallinero sencillo',
      price: 480000,
      description: 'Una opción económica y funcional para mantener a tus gallinas seguras.',
      imagePaths: ['assets/gallinero2.jpg'],
      category: 'Aves',
      medidas: '100x70x80 cm',
      incluye: 'Nidos, área de patio',
      materiales: 'Madera tratada, malla metálica',
      color: 'Madera natural',
    ),

    // --- Productos de Gatos ---
     Product(
      id: 'gato001',
      name: 'Rascador triangular',
      price: 40000,
      description: 'Un gato con su propio castillo es un gato verdaderamente feliz.',
      imagePaths: ['assets/rascador_triangular.jpg'], 
      category: 'Gatos',
      medidas: '50x50x100 cm',
      incluye: 'Base antideslizante, cuerda de sisal',
      materiales: 'Madera, sisal, tela suave',
      color: 'Beige y marrón',
    
    ),
    Product(
      id: 'gato002', 
      name:'Rascador vela', 
      price: 30000, 
      description: 'Un rascador elegante y funcional para tu gato.',
      imagePaths: ['assets/rascador_vela.jpg'], 
      category: 'Gatos',
      medidas: '40x40x90 cm',
      incluye: 'Base antideslizante, cuerda de sisal',
      materiales: 'Madera, sisal, tela suave',
      color: 'Gris y blanco',
    ),
    Product(
      id: 'gato003',
      name: 'Rascador cara de gato',
      price: 45000,
      description: 'Rascador ideal para gatos que aman rascar.',
      imagePaths: ['assets/rascador_carade_gato.jpg'],
      category: 'Gatos',
      medidas: '45x45x95 cm',
      incluye: 'Base antideslizante, cuerda de sisal',
      materiales: 'Madera, sisal, tela suave',
      color: 'Marrón y beige',
    ),

    Product(
      id: 'gato004',
      name: 'Rascador Bengali',
      price: 45000,
      description: 'Rascador ideal para gatos que aman rascar.',
      imagePaths: ['assets/rascador_bengali.jpeg'],
      category: 'Gatos',
      medidas: '55x55x110 cm',
      incluye: 'Base antideslizante, cuerda de sisal',
      materiales: 'Madera, sisal, tela suave',
      color: 'Marrón y beige',
    ),

    Product(
      id: 'gato005',
      name: 'Rascador Pez',
      price: 70000,
      description: 'Rascador ideal para gatos que aman rascar.',
      imagePaths: ['assets/rascador_pez.jpeg'],
      category: 'Gatos',
      medidas: '60x60x120 cm',
      incluye: 'Base antideslizante, cuerda de sisal',
      materiales: 'Madera, sisal, tela suave',
      color: 'Azul y blanco'
    ),

    Product(
      id: 'gato006',
      name: 'Nido Helmo',
      price: 90000,
      description: 'Rascador ideal para gatos que aman rascar.',
      imagePaths: ['assets/nido_elmo.jpeg'],
      category: 'Gatos',
      medidas: '40x40x50 cm',
      incluye: 'Base antideslizante, cuerda de sisal',
      materiales: 'Madera, sisal, tela suave',
      color: 'Rojo y blanco'
    ),

    Product(
      id: 'gato007',
      name: 'Gimnasio sencillo',
      price: 100000,
      description: 'Rascador ideal para gatos que aman rascar.',
      imagePaths: ['assets/gym_sencillo.jpg'],
      category: 'Gatos',
      medidas: '60x60x120 cm',
      incluye: 'Base antideslizante, cuerda de sisal, juguetes colgantes',
      materiales: 'Madera, sisal, tela suave',
      color: 'Beige y marrón'
    ),

     Product(
      id: 'gato008',
      name: 'Gimnasio Cristal',
      price: 680000,
      description: 'Rascador ideal para gatos que aman rascar.',
      imagePaths: ['assets/gimnasio_cristal.jpg'],
      category: 'Gatos',
      medidas: '70x70x130 cm',
      incluye: 'Base antideslizante, cuerda de sisal, juguetes colgantes',
      materiales: 'Madera, sisal, tela suave, cristal',
      color: 'Transparente y blanco'
    ),

      Product(
      id: 'gato009',
      name: 'Gimnasio Castillo',
      price: 470000,
      description: 'Rascador ideal para gatos que aman rascar.',
      imagePaths: ['assets/gimnasio_castillo.jpg'],
      category: 'Gatos',
      medidas: '80x80x150 cm',
      incluye: 'Base antideslizante, cuerda de sisal, juguetes colgantes',
      materiales: 'Madera, sisal, tela suave',
      color: 'Beige y marrón'
    ),


     Product(
      id: 'gato010',
      name: 'Gimnasio Ingenio',
      price: 150000,
      description: 'Rascador ideal para gatos que aman rascar.',
      imagePaths: ['assets/gimnasio_ingenio.jpg'],
      category: 'Gatos',
      medidas: '55x55x100 cm',
      incluye: 'Base antideslizante, cuerda de sisal, juguetes colgantes',
      materiales: 'Madera, sisal, tela suave',
      color: 'Beige y marrón'
    ),

    Product(
      id: 'gato011',
      name: 'Gimnasio Pared',
      price: 320000,
      description: 'Rascador ideal para gatos que aman rascar.',
      imagePaths: ['assets/gym_pared.jpg'],
      category: 'Gatos',
      medidas: '70x20x100 cm',
      incluye: 'Base antideslizante, cuerda de sisal, juguetes colgantes',
      materiales: 'Madera, sisal, tela suave',
      color: 'Beige y marrón'
    ),


    // --- Productos de Perros---
    Product(
      id: 'perro001',
      name: 'Cama para Perro',
      price: 150000,
      description: 'Cama cómoda y lavable para el descanso de tu mascota.',
      imagePaths: ['assets/cama_perro.jpg'], // Asegúrate que las rutas existan
      category: 'Perros',
      medidas: '80x60x20 cm',
      incluye: 'Cojín lavable',
      materiales: 'Tela suave, espuma de alta densidad',
      color: 'Azul y gris'
    ),

    Product(
      id: 'perro002',
      name: 'Casa para perros',
      price: 200000,
      description: 'Casa cómoda y lavable para el descanso de tu mascota.',
      imagePaths: ['assets/casa1.jpg'], // Asegúrate que las rutas existan
      category: 'Perros',
      medidas: '80x60x60 cm',
      incluye: 'Cojín lavable',
      materiales: 'Tela suave, espuma de alta densidad',
      color: 'Azul y gris'
    ),

    Product(
      id: 'perro003',
      name: 'Iglue',
      price: 30000,
      description: 'Casa cómoda y lavable para el descanso de tu mascota.',
      imagePaths: ['assets/iglue.jpg'], // Asegúrate que las rutas existan
      category: 'Perros',
      medidas: '70x50x50 cm',
      incluye: 'Cojín lavable',
      materiales: 'Tela suave, espuma de alta densidad',
      color: 'Azul y gris'
    ),

    Product(
      id: 'perro004',
      name: 'Casa terraza',
      price: 170000,
      description: 'Casa cómoda y lavable para el descanso de tu mascota.',
      imagePaths: ['assets/casa_terraza.jpg'], // Asegúrate que las rutas existan
      category: 'Perros',
      medidas: '80x60x60 cm',
      incluye: 'Cojín lavable',
      materiales: 'Tela suave, espuma de alta densidad',
      color: 'Azul y gris'
    ),

     Product(
      id: 'perro005',
      name: 'Base cama',
      price: 80000,
      description: 'Casa cómoda y lavable para el descanso de tu mascota.',
      imagePaths: ['assets/base_cama.jpg'], // Asegúrate que las rutas existan
      category: 'Perros',
      medidas: '80x60x20 cm',
      incluye: 'Cojín lavable',
      materiales: 'Tela suave, espuma de alta densidad',
      color: 'Azul y gris'
    ),

    Product(
      id: 'perro006',
      name: 'Casa pequeña',
      price: 100000,
      description: 'Casa cómoda y lavable para el descanso de tu mascota.',
      imagePaths: ['assets/casa_pequeña.jpg'], // Asegúrate que las rutas existan
      category: 'Perros',
      medidas: '70x50x50 cm',
      incluye: 'Cojín lavable',
      materiales: 'Tela suave, espuma de alta densidad',
      color: 'Azul y gris'
    ),

    Product(
      id: 'perro007',
      name: 'Casa grande',
      price: 200000,
      description: 'Casa cómoda y lavable para el descanso de tu mascota.',
      imagePaths: ['assets/casa_grande.jpg'], // Asegúrate que las rutas existan
      category: 'Perros',
      medidas: '100x80x80 cm',
      incluye: 'Cojín lavable',
      materiales: 'Tela suave, espuma de alta densidad',
      color: 'Azul y gris'
    ), 

     // --- Productos de conejos---
    Product(
      id: 'conejo001',
      name: 'Jaula para conejos',
      price: 650000,
      description: 'Cama cómoda y lavable para el descanso de tu conejo.',
      imagePaths: ['assets/jaula_castillo.jpg'], 
      category: 'Conejos',
      medidas: '80x50x70 cm',
      incluye: 'Base antideslizante, cuerda de sisal',
      materiales: 'Madera, sisal, tela suave',
      color: 'Beige y marrón',
    ),

     Product(
      id: 'conejo002',
      name: 'Jaula doble bandeja',
      price: 215000,
      description: 'Cama cómoda y lavable para el descanso de tu conejo.',
      imagePaths: ['assets/jaula_doble.jpg'], 
      category: 'Conejos',
      medidas: '80x50x70 cm',
      incluye: 'Base antideslizante, cuerda de sisal',
      materiales: 'Madera, sisal, tela suave',
      color: 'Beige y marrón'
    ),

    Product(
      id: 'conejo003',
      name: 'Casa jaula sencilla',
      price: 165000,
      description: 'Cama cómoda y lavable para el descanso de tu conejo.',
      imagePaths: ['assets/casa_jaula.jpg'], 
      category: 'Conejos',
      medidas: '80x60x60 cm',
      incluye: 'Cojín lavable',
      materiales: 'Tela suave, espuma de alta densidad',
      color: 'Azul y gris'
    ),

     Product(
      id: 'conejo004',
      name: 'Jaula festival',
      price: 450000,
      description: 'Cama cómoda y lavable para el descanso de tu conejo.',
      imagePaths: ['assets/jaula_festival.jpg'], 
      category: 'Conejos',
      medidas: '80x50x70 cm',
      incluye: 'Base antideslizante, cuerda de sisal',
      materiales: 'Madera, sisal, tela suave',
      color: 'Beige y marrón'
    ),
  ];

  


  // Función para obtener todos los productos
  List<Product> getProducts() {
    return _products;
  }

  // Función para obtener productos de una categoría específica
  List<Product> getProductsByCategory(String category) {
    return _products.where((product) => product.category == category).toList();
  }
}

