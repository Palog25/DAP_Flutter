import 'package:flutter/material.dart';
import 'package:inicio_sesion_palomagg/Entities/producto.dart';

class CalcularScreen extends StatelessWidget {
  final Producto masBarato;
  final Producto masCaro;
  final Producto mayorCantidad;
  final Producto menorCantidad;
  final double promedio;

  const CalcularScreen({
    super.key,
    required this.masBarato,
    required this.masCaro,
    required this.mayorCantidad,
    required this.menorCantidad,
    required this.promedio,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Resultados"),
      ),
      body: SingleChildScrollView(
  child: Center(
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: SizedBox(
        width: double.infinity,
        child: Text(
          """
Más barato:
Nombre: ${masBarato.nombre}
Descripción: ${masBarato.descripcion}
Precio: ${masBarato.precio}

Más caro:
Nombre: ${masCaro.nombre}
Descripción: ${masCaro.descripcion}
Precio: ${masCaro.precio}

Mayor cantidad:
Nombre: ${mayorCantidad.nombre}
Descripción: ${mayorCantidad.descripcion}
Cantidad: ${mayorCantidad.cantidad}

Menor cantidad:
Nombre: ${menorCantidad.nombre}
Descripción: ${menorCantidad.descripcion}
Cantidad: ${menorCantidad.cantidad}

Precio promedio:
${promedio.toStringAsFixed(2)}
""",
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 22,
          ),
        ),
      ),
    ),
  ),
),
    );
  }
}