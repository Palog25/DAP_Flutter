import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

String appTitle = "Login";
String loginUsername = "Paloma";
String loginPassword = "1234567890";

String username = "";
String password = "";
bool obscurePassword = true;

String informar = "Ingrese su usuario y contraseña";

TextEditingController usernameController = TextEditingController();
TextEditingController passwordController = TextEditingController();

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              appTitle,
              style: const TextStyle(
                fontSize: 70,
                color: Color.fromARGB(255, 74, 122, 26),
              ),
            ),

            const SizedBox(height: 80),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50),
              child: Column(
                children: [
                  TextField(
                    controller: usernameController,
                    decoration: const InputDecoration(
                      labelText: "Usuario",
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 20),

                  TextField(
                    controller: passwordController,
                    obscureText: obscurePassword,
                    decoration: const InputDecoration(
                      labelText: "Contraseña",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                username = usernameController.text;
                password = passwordController.text;

                if (username.isEmpty || password.isEmpty) {
                  informar = "Llene ambos campos";
                } else if (username == loginUsername &&
                    password == loginPassword) {
                  informar = "Puede ingresar";

                  context.push(
                    "/home",
                    extra: username,
                  );
                } else {
                  informar = "Las credenciales no son correctas";
                }

                passwordController.clear();

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(informar),
                  ),
                );

                setState(() {});
              },
              child: const Text("Ingresar"),
            ),
          ],
        ),
      ),
    );
  }
}