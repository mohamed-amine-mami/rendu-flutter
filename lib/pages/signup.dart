import 'package:flutter/material.dart';

class Signup extends StatelessWidget {
  const Signup({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Inscription"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              child: Image.asset(
                "assets/images/minecraft.jpg",
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            const _OutlinedInput(label: "Username", textInputType: TextInputType.name),
            const _OutlinedInput(label: "Email", textInputType: TextInputType.emailAddress),
            const _OutlinedInput(label: "Mot de passe", obscureText: true),
            const _OutlinedInput(label: "Année de naissance", textInputType: TextInputType.number),
            const _OutlinedInput(label: "Adresse de facturation", maxLines: 2),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // TODO: handle registration later
              },
              child: const Text("S'inscrire"),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () {},
              child: const Text("Annuler"),
            ),
            TextButton(
              onPressed: () {},
              child: const Text("Déjà un compte ? Se connecter"),
            )
          ],
        ),
      ),
    );
  }
}

class _OutlinedInput extends StatelessWidget {
  final String label;
  final bool obscureText;
  final int maxLines;
  final TextInputType? textInputType;

  const _OutlinedInput({
    required this.label,
    this.obscureText = false,
    this.maxLines = 1,
    this.textInputType,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        keyboardType: textInputType,
        obscureText: obscureText,
        maxLines: maxLines,
        decoration: InputDecoration(
          border: const OutlineInputBorder(),
          labelText: label,
        ),
      ),
    );
  }
}