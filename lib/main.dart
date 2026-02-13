import 'package:flutter/material.dart';

void main() => runApp(AppFinanzas());

class AppFinanzas extends StatelessWidget {
  const AppFinanzas({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, 
      home: ingresosFilasColumnas()
    );
  }
} // Fin clase App Finanzas

class ingresosFilasColumnas extends StatelessWidget {
  const ingresosFilasColumnas({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'FinanTrack-Edgar Orozco',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
        actions: [
          // Action 1: Icono de Ingresos (Billete)
          IconButton(
            icon: const Icon(Icons.attach_money, color: Colors.white),
            onPressed: () {}, // Acción vacía por ahora
            tooltip: 'Ingresos',
          ),
          // Action 2: Icono de Fuentes (Banco/Balance)
          IconButton(
            icon: const Icon(Icons.account_balance, color: Colors.white),
            onPressed: () {},
            tooltip: 'Fuentes',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0), // Margen alrededor de todo
        child: Column(
          // Distribuye el espacio verticalmente para separar las filas
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // --- FILA 1: Naranja y Amarillo ---
            Row(
              children: [
                // Usamos Expanded para que cada caja ocupe el 50% del ancho
                Expanded(
                  child: _crearCajaFinanciera(
                    color: Colors.orange,
                    icono: Icons.savings,
                    texto: "Ahorros",
                  ),
                ),
                const SizedBox(width: 16), // Espacio entre las cajas
                Expanded(
                  child: _crearCajaFinanciera(
                    // Un amarillo más oscuro para que se vea el texto blanco
                    color: Colors.yellow[700]!, 
                    icono: Icons.tips_and_updates,
                    texto: "Ideas",
                  ),
                ),
              ],
            ),

            // --- FILA 2: Magenta y Verde ---
            Row(
              children: [
                Expanded(
                  child: _crearCajaFinanciera(
                    color: Colors.purpleAccent, // Magenta / Púrpura
                    icono: Icons.shopping_bag,
                    texto: "Gastos",
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _crearCajaFinanciera(
                    color: Colors.green,
                    icono: Icons.trending_up,
                    texto: "Inversión",
                  ),
                ),
              ],
            ),

            // --- FILA 3: Azul y Rojo ---
            Row(
              children: [
                Expanded(
                  child: _crearCajaFinanciera(
                    color: Colors.blue,
                    icono: Icons.pie_chart,
                    texto: "Reportes",
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _crearCajaFinanciera(
                    color: Colors.red,
                    icono: Icons.warning,
                    texto: "Deudas",
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // --- MÉTODO AGREGADO PARA CORREGIR EL ERROR ---
  // Este método construye la cajita visual. Sin esto, el código no compila.
  Widget _crearCajaFinanciera({required Color color, required IconData icono, required String texto}) {
    return Container(
      height: 100, // Altura definida para que se vea la caja
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10), // Bordes redondeados opcionales
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icono, color: Colors.white, size: 40),
          const SizedBox(height: 5),
          Text(
            texto,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

} // Fin clase ingresosFilasColumnas