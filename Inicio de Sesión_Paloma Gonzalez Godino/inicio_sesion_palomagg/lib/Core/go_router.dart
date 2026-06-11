import 'package:go_router/go_router.dart';
import 'package:inicio_sesion_palomagg/Screens/CalcularScreen.dart';
import 'package:inicio_sesion_palomagg/Screens/HomeScreen.dart';
import 'package:inicio_sesion_palomagg/Screens/LoginScreen.dart';




final appRouter = GoRouter(
  initialLocation: "/login",
 
  routes: [
   
 
  GoRoute(path: "/login", builder: (context, state) => const LoginScreen()),
  GoRoute(
  path: "/home",
  builder: (context, state) => HomeScreen(
    username: state.extra as String,
  ),
),
  GoRoute(
  path: "/calcular",
  builder: (context, state) {
    final datos = state.extra as Map<String, dynamic>;

    return CalcularScreen(
      masBarato: datos['masBarato'],
      masCaro: datos['masCaro'],
      mayorCantidad: datos['mayorCantidad'],
      menorCantidad: datos['menorCantidad'],
      promedio: datos['promedio'],
    );
  },
),
]
 
);

