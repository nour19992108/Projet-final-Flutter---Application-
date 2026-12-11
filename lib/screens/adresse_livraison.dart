import 'package:flutter/material.dart';
import 'type_livraison.dart';

class AdresseLivraison extends StatefulWidget {
  final String typeObjet;
  final String adresseRecuperation;

  const AdresseLivraison({
    super.key,
    required this.typeObjet,
    required this.adresseRecuperation,
  });

  @override
  State<AdresseLivraison> createState() =>
      _AdresseLivraisonState();
}

class _AdresseLivraisonState
    extends State<AdresseLivraison> {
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
        title: const Text('Adresse de livraison'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Icon(
                Icons.local_shipping,
                size: 80,
                color: Colors.blue,
              ),
              const SizedBox(height: 20),
              Text('Objet : ${widget.typeObjet}'),
              Text(
                'Départ : ${widget.adresseRecuperation}',
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: adresseController,
                decoration: const InputDecoration(
                  labelText: 'Adresse de livraison',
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
    builder: (context) => TypeLivraison(
      typeObjet: widget.typeObjet,
      adresseRecuperation: widget.adresseRecuperation,
      adresseLivraison: adresseController.text.trim(),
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