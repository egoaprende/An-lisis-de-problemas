import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // AppBar simple para identificar la pantalla principal
      appBar: AppBar(
        title: const Text("Inicio - Citas Médicas"),
      ),

      // Se usa SingleChildScrollView para evitar overflow en pantallas pequeñas
      body: SingleChildScrollView(
        child: Column(
          // Se usa Column para organizar los elementos principales verticalmente
          // porque representa la jerarquía natural: información importante arriba y opciones abajo
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // STACK para mostrar tarjeta con información destacada
            // Justificación: Permite superponer un icono de alerta sobre la tarjeta
            Stack(
              children: [

                Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),

                  // COLUMN dentro de la tarjeta para organizar texto verticalmente
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Próxima cita",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      Text("Dr. Juan Pérez"),
                      Text("20 Oct 2026 - 10:00 AM"),
                    ],
                  ),
                ),

                // Positioned permite colocar el icono sobre la tarjeta
                const Positioned(
                  right: 24,
                  top: 24,
                  child: Icon(Icons.notifications, color: Colors.red),
                )
              ],
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Opciones",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 10),

            // GRIDVIEW para mostrar acciones principales en formato de menú
            // Justificación: Permite acceso rápido a funcionalidades con distribución uniforme
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: [

                // Cada opción se envuelve en Container para dar estilo y espacio
                _buildMenuItem(Icons.history, "Historial de citas"),
                _buildMenuItem(Icons.add_circle, "Agendar cita"),
                _buildMenuItem(Icons.notifications_active, "Notificaciones"),
                _buildMenuItem(Icons.person, "Perfil"),

              ],
            ),

            const SizedBox(height: 10),


          ],
        ),
      ),
    );
  }

  // Widget reutilizable para opciones del menú
  // Se usa Column para organizar icono y texto verticalmente
  // Container permite aplicar padding, color y bordes
  Widget _buildMenuItem(IconData icon, String title) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 32),
          const SizedBox(height: 8),
          Text(title, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
