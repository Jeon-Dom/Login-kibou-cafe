import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usuarioController = TextEditingController();
  final TextEditingController _claveController = TextEditingController();

  void _ingresar() {
    final usuario = _usuarioController.text.trim();
    final clave = _claveController.text.trim();

    if (usuario.isEmpty || clave.isEmpty) {
      _mostrarMensaje('Por favor, complete todos los campos');
      return;
    }

    _mostrarMensaje('Ingresando con usuario: $usuario');
  }

  void _registrar() {
    _mostrarMensaje('Función de registro activada');
  }

  void _olvidoContrasena() {
    _mostrarMensaje('Función de recuperación de contraseña');
  }

  void _noTieneUsuario() {
    _mostrarMensaje('Redirigiendo a creación de cuenta');
  }

  void _mostrarMensaje(String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje),
        backgroundColor: const Color(0xFF6B4226),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F2E7),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Container(
                width: 400,
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.white,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Logo Kibou Café
                    Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.asset(
                            "assets/images/logo kibou.jpg",
                            width: 120,
                            height: 120,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 120,
                                height: 120,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF6B4226),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: const Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.coffee, size: 40, color: Colors.white),
                                    SizedBox(height: 5),
                                    Text(
                                      "Kibou Café",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Column(
                          children: [
                            Text(
                              "ESPERANZA EN CADA TAZA",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF6B4226),
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              "KIBOU CAFE",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF6B4226),
                                letterSpacing: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Título
                    const Text(
                      "Iniciar Sesión",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF6B4226),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Ingresa tus credenciales",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 30),

                    // Campo de usuario
                    _buildTextField(
                      controller: _usuarioController,
                      label: "Usuario",
                      hint: "Ingrese su usuario",
                      icon: Icons.person,
                    ),
                    const SizedBox(height: 20),

                    // Campo de clave
                    _buildTextField(
                      controller: _claveController,
                      label: "Contraseña",
                      hint: "Ingrese su contraseña",
                      icon: Icons.lock,
                      isPassword: true,
                    ),
                    const SizedBox(height: 15),

                    // Botones de ayuda
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton(
                          onPressed: _olvidoContrasena,
                          style: TextButton.styleFrom(
                            foregroundColor: const Color(0xFF8B5E3C),
                          ),
                          child: const Text(
                            "¿Olvidó su contraseña?",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: _noTieneUsuario,
                          style: TextButton.styleFrom(
                            foregroundColor: const Color(0xFF4F7942),
                          ),
                          child: const Text(
                            "¿No tiene usuario?",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),

                    // Botones principales
                    Row(
                      children: [
                        Expanded(
                          child: _buildButton(
                            text: "Ingresar",
                            color: const Color(0xFF6B4226),
                            onPressed: _ingresar,
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: _buildButton(
                            text: "Registrar",
                            color: const Color(0xFF4F7942),
                            onPressed: _registrar,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    bool isPassword = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Color(0xFF6B4226),
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: isPassword,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon, color: const Color(0xFF6B4226)),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.grey),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF6B4226)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildButton({
    required String text,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}