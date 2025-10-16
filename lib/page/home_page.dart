import 'package:flutter/material.dart'; // Importa los widgets básicos de Material Design.
import 'package:flutter/services.dart'; // Se usa en ZoomedImageScreen para el modo pantalla completa.
import 'package:login/page/product_list_page.dart'; // pantalla perros


class HomePage extends StatelessWidget {
  static const String id = 'home_page'; 
  const HomePage({super.key}); 

  // Widget para crear las tarjetas del catálogo (las imágenes grandes)
  Widget _buildCatalogImage(String rutaImg, {VoidCallback? onTap}) {
    return Expanded( // Permite que el widget tome el espacio restante disponible en la fila.
      child: Padding(
        padding: const EdgeInsets.all(8.0), // Espaciado alrededor de cada imagen.
        child: GestureDetector(
          onTap: onTap,
          child: ClipRRect( // Recorta la imagen en un rectángulo redondeado.
            borderRadius: BorderRadius.circular(10.0),
            child: Image.asset( 
              rutaImg,
              fit: BoxFit.cover, // Cubre el espacio asignado manteniendo la proporción.
              height: 180,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold( // Proporciona la estructura visual básica (fondo, barra inferior).
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SafeArea( // Asegura que el contenido no interfiera con barras de sistema (notch, etc.).
          child: SingleChildScrollView( // Permite hacer scroll si el contenido excede la pantalla.
            child: Column( // Organiza los elementos verticalmente.
              crossAxisAlignment: CrossAxisAlignment.start, // Alinea los hijos a la izquierda.
              children: [
                // 1. ENCABEZADO Merca Mascotas y el icono de Salir
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: SizedBox(
                    height: 80,
                    child: Stack( // Permite superponer widgets (logo en el centro, botón Salir en la esquina).
                      children: [
                        Center(
                          child: Image.asset( // Logo centrado.
                            'assets/logo.png',
                            height: 70,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Align(
                          alignment: Alignment.topRight, // Coloca el widget en la esquina superior derecha.
                          child: Padding(
                            padding: const EdgeInsets.only(top: 16.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: const [
                                Icon(Icons.logout, color: Colors.black, size: 24), // Ícono de Salir.
                                SizedBox(height: 4),
                                Text('Salir', // Texto "Salir".
                                    style: TextStyle(color: Colors.black, fontSize: 14)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // texto debajo del logo
                const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Text(
                    'Encuentra lo perfecto para tu mascota',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ),
                // catálogo de imágenes 2x2 (usa el widget auxiliar)
                Column(
                  children: [
                    Row(
                      children: [
                        _buildCatalogImage(
                          'assets/gato.jpg',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const ProductListPage(categoryName: 'Gatos')),
                            );
                          },
                        ),
                        _buildCatalogImage(
                          'assets/perro.jpg',
                          onTap: (){
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const ProductListPage(categoryName: 'Perros')),
                            );
                          },
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        _buildCatalogImage('assets/conejo.jpg'
                        , onTap: (){
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const ProductListPage(categoryName: 'Conejos')),
                            );
                          },
                        ),
                        _buildCatalogImage('assets/pericos.jpg',
                          onTap: (){
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const ProductListPage(categoryName: 'Aves')),
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // texto mascotas felices
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: Text(
                    'Mascotas felices',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),

                // Widgets reutilizables TestimonioCard
                const TestimonioCard(imagen: "assets/testimonio1.jpeg", texto: "¡¡¡ Cooki estrenando su cama nueva y no quiere salir de ella !!! 🐶🛏️💤",),
                const TestimonioCard(imagen: "assets/testimonio2.jpeg", texto: "¡¡¡ Algodón estrenando su gym con toda la elegancia felina 😺✨ !!!",),
                const TestimonioCard(imagen: "assets/testimonio3.jpeg", texto: "¡¡¡ Romina feliz con su nueva casita de madera 🏠🐕 !!!",),
                const TestimonioCard(imagen: "assets/testimonio4.jpeg", texto: "¡¡¡ Mono y Chimoli no paran de jugar en su nuevo espacio 😸🎉 !!!",),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black,
        backgroundColor: Color.fromARGB(255, 241, 222, 228),
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: 'Catálogo',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.call),
            label: 'Contacto',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Carrito',
          ),
        ],
      ),
    );
  }
}

class CustomBottomNavigtionBar {
}

//targeta testimonio reutilizable
class TestimonioCard extends StatelessWidget {
  final String imagen; // Ruta de la imagen para este testimonio.
  final String texto; // Texto del testimonio.

  const TestimonioCard({super.key, required this.imagen, required this.texto,});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder( // Obtiene las restricciones de tamaño del padre para calcular el ancho de la imagen.
      builder: (context, constraints) {
        final imageWidth = constraints.maxWidth * 0.45; // La imagen toma el 45% del ancho total de la tarjeta.

        return Card( // Widget que representa la tarjeta del testimonio.
          margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12),),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row( // Contenedor principal para la imagen (izquierda) y el texto/botón (derecha).
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. IMAGEN ENVUELTA EN GESTURE DETECTOR Y HERO
                GestureDetector( // Permite detectar el toque en la imagen.
                  onTap: () {
                    // Navega a la pantalla de zoom.
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ZoomedImageScreen(
                          imagePath: imagen,
                        ),
                      ),
                    );
                  },
                  child: Hero( // Widget que permite la animación suave de la imagen al navegar.
                    tag: imagen, // Etiqueta única para emparejar la imagen entre pantallas.
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.asset( // Imagen del testimonio.
                        imagen,
                        width: imageWidth,
                        height: imageWidth,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12), // Espacio horizontal entre imagen y texto.
                //CONTENIDO (Texto y Botón) a la derecha
                Expanded( // El texto y el botón toman el espacio restante.
                  child: Column( // Organiza el texto y el botón verticalmente.
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // TEXTO:
                      Text( // Muestra el texto del testimonio.
                        texto,
                        style: const TextStyle(fontSize: 14),
                        textAlign: TextAlign.justify,
                      ),
                      const SizedBox(height: 10),
                      
                      //  CARTA NEGRA/BOTÓN:
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: SizedBox(
                          width: double.infinity, // Hace que el botón ocupe todo el ancho disponible.
                          child: ElevatedButton.icon(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              padding: const EdgeInsets.symmetric(vertical: 8), 
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0),),
                              minimumSize: const Size(0, 36),// Altura mínima del botón.
                            ),
                            icon: const Icon(Icons.favorite, color: Colors.red, size: 20), // Corazón rojo.
                            label: const Text(
                              "Clientes satisfechos",
                              style: TextStyle(color: Colors.white, fontSize: 14),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// Pantalla para mostrar la imagen en modo zoom (pantalla completa).
class ZoomedImageScreen extends StatefulWidget {
  final String imagePath; // Ruta de la imagen a mostrar.
  
  const ZoomedImageScreen({super.key, required this.imagePath});

  @override
  State<ZoomedImageScreen> createState() => _ZoomedImageScreenState();
}

class _ZoomedImageScreenState extends State<ZoomedImageScreen> {
  // Estado local, inicializado en 0 en cada apertura
  int _likes = 0; // Contador de likes.
  int _views = 0; // Contador de vistas.
  bool _isLiked = false; // Estado del like para cambiar el color del corazón.

  @override
  void initState() {
    super.initState();
    // 1. La vista siempre inicia en 0 y se incrementa 1 al abrir.
    _views++; // Incrementa la vista al cargar la pantalla.
    
    // 2. Configura el modo de pantalla completa al entrar.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive, overlays: []);
    });
  }

  // Maneja el toggle de like (solo local)
  void _toggleLike() {
    setState(() { // Causa una reconstrucción del widget para actualizar la UI.
      if (_isLiked) {
        _likes--; // Disminuye el like si ya estaba activo.
      } else {
        _likes++; // Aumenta el like si no estaba activo.
      }
      _isLiked = !_isLiked; // Invierte el estado.
    });
  }

  // Restablece el modo de pantalla completa al salir
  void _resetSystemUI() {
    // Restablece las barras de sistema a su estado normal.
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  }

  // Función para manejar el regreso (botón o tap)
  void _handleBack(BuildContext context) {
    _resetSystemUI(); // Restablece la UI.
    Navigator.pop(context); // Cierra la pantalla actual.
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope( // Detecta el botón de retroceso nativo del teléfono.
      onWillPop: () async {
        _resetSystemUI();
        return true; // Permite que la navegación continúe (vuelve atrás).
      },
      child: Scaffold(
        backgroundColor: Colors.black, // Fondo negro para la experiencia de galería.
        body: Stack( // Permite apilar la imagen, la barra superior y los contadores.
          children: [
            // 1. IMAGEN PRINCIPAL (CENTRO)
            GestureDetector(
              onTap: () => _handleBack(context), // Cierra la pantalla al tocar la imagen.
              child: Center(
                child: Hero(
                  tag: widget.imagePath, // Empareja con la tarjeta para la animación.
                  child: Image.asset(
                    widget.imagePath,
                    fit: BoxFit.contain, // Muestra la imagen completa dentro del espacio.
                  ),
                ),
              ),
            ),
            
            // 2. BARRA SUPERIOR (FLECHA DE REGRESO)
            Positioned( // Coloca la barra en la parte superior.
              top: 0,
              left: 0,
              right: 0,
              child: AppBar(
                toolbarHeight: 80, // Altura de la AppBar.
                backgroundColor: Colors.transparent, // Fondo transparente.
                elevation: 0,
                leading: IconButton( // Flecha de regreso (al lado izquierdo).
                  icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
                  onPressed: () => _handleBack(context),
                ),
                title: const Text('Mascotas felices', style: TextStyle(color: Colors.white)),
              ),
            ),
            
            //  CONTADORES (LIKES Y VISTAS) EN LA ESQUINA INFERIOR DERECHA
            Positioned( // Coloca el widget en la esquina inferior derecha.
              bottom: 40,
              right: 20,
              child: Column( // Organiza los iconos y números verticalmente.
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Botón de Me Gusta
                  GestureDetector(
                    onTap: _toggleLike, // Llama a la función local para sumar/restar likes.
                    child: Icon( // Muestra el corazón relleno o solo el contorno.
                      _isLiked ? Icons.favorite : Icons.favorite_border,
                      color: _isLiked ? Colors.red : Colors.white,
                      size: 32,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Contador de Me Gusta
                  Text(
                    '$_likes', // Muestra el contador de likes local.
                    style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  
                  // Icono de Vistas (Ojo)
                  const Icon(
                    Icons.remove_red_eye_outlined,
                    color: Colors.white,
                    size: 32,
                  ),
                  const SizedBox(height: 4),
                  // Contador de Vistas
                  Text(
                    '$_views', // Muestra el contador de vistas local (inicia en 1).
                    style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
