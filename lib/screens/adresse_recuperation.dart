import 'package:flutter/material.dart';
import 'adresse_livraison.dart';

class AdresseRecuperation extends StatefulWidget {
  final String typeObjet;

  const AdresseRecuperation({
    super.key,
    required this.typeObjet,
  });

  @override
  State<AdresseRecuperation> createState() =>
      _AdresseRecuperationState();
}

class _AdresseRecuperationState
    extends State<AdresseRecuperation> {
  final _formKey = GlobalKey<FormState>();
  final adresseController = TextEditingController();

  @override
  void dispose() {
    adresseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Adresse de récupération'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Icon(
                Icons.location_on,
                size: 80,
                color: Colors.blue,
              ),
              const SizedBox(height: 20),
              Text('Objet : ${widget.typeObjet}'),
              const SizedBox(height: 20),
              TextFormField(
                controller: adresseController,
                decoration: const InputDecoration(
                  labelText: 'Adresse de récupération',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty) {
                    return 'Veuillez saisir une adresse';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => AdresseLivraison(
      typeObjet: widget.typeObjet,
      adresseRecuperation: adresseController.text.trim(),
    ),
  ),
);
                  }
                },
                child: const Text('Continuer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}