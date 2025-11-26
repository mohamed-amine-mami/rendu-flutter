import 'package:flutter/material.dart';

class Pass extends StatelessWidget {
  const Pass({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

    return Scaffold(
      appBar: AppBar(title: const Text("Reinitialiser le mot de passe")),
      body: Form(
        key: _formKey,
        child: ListView(
          children: [
            Container(
              width: double.infinity,
              margin: const EdgeInsets.fromLTRB(20, 0, 20, 10),
              child: Image.asset(
                "assets/images/minecraft.jpg",
                width: 460,
                height: 215,
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(10, 50, 10, 10),
              child: TextFormField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "email",
                ),
                validator: (String? value) {
                  if (value!.isEmpty) return "Le email ne peut pas être vide.";
                  return null;
                },
              ),
            ),
            
            Container(
              margin: const EdgeInsets.fromLTRB(10, 20, 10, 0),
              child: ElevatedButton(
                child: const Text("Reinitialiser le mot de passe"),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // Show success message
                  }
                },
              ),
            ),
            
            
          ],
        ),
      ),
    );
  }
}
