import 'package:flutter/material.dart';

class ProfileSett extends StatelessWidget {
  const ProfileSett({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

    return Scaffold(
      appBar: AppBar(title: const Text("S'authentifier")),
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
                  labelText: "mot de passe actuell",
                ),
                validator: (String? value) {
                  if (value!.isEmpty) return "Le mot de passe actuell ne peut pas être vide.";
                  return null;
                },
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(10, 0, 10, 10),
              child: TextFormField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "nouveau mot de passe",
                ),
                validator: (String? value) {
                  if (value!.isEmpty)
                    return "Le nouveau mot de passe ne peut pas être vide.";
                  return null;
                },
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(10, 0, 10, 20),
              child: TextFormField(
                maxLines: 4,
                decoration: InputDecoration(border: OutlineInputBorder(), labelText: "Adresse de facturation"),
                validator: (value) {
                  if(value!.isEmpty || value.length < 20)
                    return "Veuillez entrer une adresse de facturation.";
                  return null;
                },
                onSaved: (value) {
                },
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(10, 20, 10, 0),
              child: ElevatedButton(
                child: const Text("enrigistrer"),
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
