import 'package:flutter/material.dart';
import 'package:login/page/home_page.dart';


class RegistroApp extends StatefulWidget {
  static const String id = 'Registro_page'; // routes
  const RegistroApp
  ({super.key});

  @override
  State<RegistroApp> createState() => _RegistroAppState();
}

class _RegistroAppState extends State<RegistroApp> {
  final _formKey = GlobalKey<FormState>();
  
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _apellidoController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _nombreController.dispose();
    _apellidoController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }
  
  Widget _textFieldNombre(BuildContext context) {
    return _TextFieldGeneral(
      controller: _nombreController,
      labelText: "Nombre",
      icon: Icons.person_outline,
      keyboardType: TextInputType.name,
      obscureText: false,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Ingrese su nombre";
        }
        return null;
      },
    );
  }

  Widget _textFieldApellido(BuildContext context) {
    return _TextFieldGeneral(
      controller: _apellidoController,
      labelText: "Apellido",
      icon: Icons.person_outline,
      keyboardType: TextInputType.name,
      obscureText: false,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Ingrese su apellido";
        }
        return null;
      },
    );
  }

  Widget _textFieldEmail(BuildContext context) {
    // Reutilizamos la lógica de validación de email
    return _TextFieldGeneral(
      controller: _emailController,
      labelText: "Correo Electrónico",
      icon: Icons.email_outlined,
      keyboardType: TextInputType.emailAddress,
      obscureText: false,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Ingrese su correo electrónico";
        }
        String pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
        RegExp regExp = RegExp(pattern);

        if (!regExp.hasMatch(value)) {
          return "Ingrese un correo electrónico válido";
        }
        return null;
      },
    );
  }

  Widget _textFieldPassword(BuildContext context) {
    return _TextFieldGeneral(
      controller: _passwordController,
      labelText: "Contraseña",
      icon: Icons.lock_outline_rounded,
      keyboardType: TextInputType.visiblePassword,
      obscureText: _obscurePassword,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Ingrese una contraseña";
        }
        if (value.length < 6) {
          return "La contraseña debe tener al menos 6 caracteres";
        }
        return null;
      },
      suffixIcon: IconButton(
        icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility),
        onPressed: () {
          setState(() {
            _obscurePassword = !_obscurePassword;
          });
        },
      ),
    );
  }

  Widget _textFieldConfirmPassword(BuildContext context) {
    return _TextFieldGeneral(
      controller: _confirmPasswordController,
      labelText: "Confirmar Contraseña",
      icon: Icons.lock_open_rounded,
      keyboardType: TextInputType.visiblePassword,
      obscureText: _obscureConfirmPassword,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Confirme su contraseña";
        }
        if (value != _passwordController.text) {
          return "Las contraseñas no coinciden";
        }
        return null;
      },
      suffixIcon: IconButton(
        icon: Icon(_obscureConfirmPassword ? Icons.visibility_off : Icons.visibility),
        onPressed: () {
          setState(() {
            _obscureConfirmPassword = !_obscureConfirmPassword;
          });
        },
      ),
    );
  }

  // --- Botón de Registro Final ---
  Widget _buttonFinalRegister(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 90),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        elevation: 5,
      ),
      child: const Text(
        "Registrarme",
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
      onPressed: () {
        if (_formKey.currentState!.validate()) {
          // Lógica de registro...
          print("Registro Exitoso:");
          print("Nombre: ${_nombreController.text}");
          print("Email: ${_emailController.text}");

          // Navegar a HomePage
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => HomePage()),
          );
        }
      },
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
      body:  Center(
        child: SingleChildScrollView(
          child:  Form(
            key: _formKey, // <-- Agrega esta línea
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(height:10), // margen desde arriba
                  Image.asset("assets/logo.png", fit: BoxFit.contain, height: 150),
                  SizedBox(height: 40), // espacio entre logo y texto
                  Text(
                    "Inicio de sesión",
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 35),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: _textFieldNombre(context),
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: _textFieldApellido(context),
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: _textFieldEmail(context),
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: _textFieldPassword(context),
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: _textFieldConfirmPassword(context),
                  ),
                  const SizedBox(height: 40),
                  
                  // BOTÓN FINAL
                  _buttonFinalRegister(context),

                  const SizedBox(height: 40), 
                ]
            )),
        )
      ),
    ));
  }
}

class _TextFieldGeneral extends StatelessWidget {
  final String labelText;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final IconData icon;
  final bool obscureText;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;

  const _TextFieldGeneral({
    required this.labelText,
    required this.controller,
    required this.keyboardType,
    required this.icon,
    required this.obscureText,
    this.validator,
    this.suffixIcon,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      validator: validator,
      decoration: InputDecoration(
        labelText: labelText,
        prefixIcon: Icon(icon),
        suffixIcon: suffixIcon,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}