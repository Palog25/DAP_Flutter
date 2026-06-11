import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:inicio_sesion_palomagg/Entities/producto.dart';
class HomeScreen extends StatefulWidget {
  final String username;

  const HomeScreen({
    super.key,
    required this.username,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController nombreController = TextEditingController();
  final TextEditingController descripcionController = TextEditingController();
  final TextEditingController precioController = TextEditingController();
  final TextEditingController cantidadController = TextEditingController();

  Producto? masBarato;
  Producto? masCaro;
  Producto? mayorCantidad;
  Producto? menorCantidad;

  double sumaPrecios = 0;
  int cantidadProductos = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Inventario"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              "Bienvenido ${widget.username}",
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 40),

            TextField(
              controller: nombreController,
              decoration: const InputDecoration(
                labelText: "Nombre",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: descripcionController,
              decoration: const InputDecoration(
                labelText: "Descripción",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: precioController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Precio",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: cantidadController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Cantidad",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                if (nombreController.text.isEmpty ||
                    descripcionController.text.isEmpty ||
                    precioController.text.isEmpty ||
                    cantidadController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Complete todos los campos"),
                    ),
                  );
                  return;
                }

                Producto producto = Producto(
                  nombre: nombreController.text,
                  descripcion: descripcionController.text,
                  precio: double.parse(precioController.text),
                  cantidad: int.parse(cantidadController.text),
                );

                cantidadProductos++;
                sumaPrecios += producto.precio;

                if (masBarato == null ||
                    producto.precio < masBarato!.precio) {
                  masBarato = producto;
                }

                if (masCaro == null ||
                    producto.precio > masCaro!.precio) {
                  masCaro = producto;
                }

                if (mayorCantidad == null ||
                    producto.cantidad > mayorCantidad!.cantidad) {
                  mayorCantidad = producto;
                }

                if (menorCantidad == null ||
                    producto.cantidad < menorCantidad!.cantidad) {
                  menorCantidad = producto;
                }

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Producto agregado"),
                  ),
                );

                nombreController.clear();
                descripcionController.clear();
                precioController.clear();
                cantidadController.clear();
              },
              child: const Text("Agregar Producto"),
            ),

            const SizedBox(height: 20),

           ElevatedButton(
  onPressed: () {
    if (cantidadProductos == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("No hay productos cargados"),
        ),
      );
      return;
    }

    double promedio = sumaPrecios / cantidadProductos;

    context.push(
      "/calcular",
      extra: {
        "masBarato": masBarato,
        "masCaro": masCaro,
        "mayorCantidad": mayorCantidad,
        "menorCantidad": menorCantidad,
        "promedio": promedio,
      },
    );
  },
  child: const Text("Calcular"),
),
          ],
        ),
      ),
    );
  }
}
