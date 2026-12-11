import 'package:flutter/material.dart';
import 'suivi_livraison.dart';

class TypeLivraison extends StatefulWidget {
  final String typeObjet;
  final String adresseRecuperation;
  final String adresseLivraison;

  const TypeLivraison({
    super.key,
    required this.typeObjet,
    required this.adresseRecuperation,
    required this.adresseLivraison,
  });

  @override
  State<TypeLivraison> createState() => _TypeLivraisonState();
}

class _TypeLivraisonState extends State<TypeLivraison> {
  String? livraisonSelectionnee;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Type de livraison'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(
              Icons.local_shipping,
              size: 80,
              color: Colors.blue,
            ),
            const SizedBox(height: 20),
            const Text(
              'Choisissez votre type de livraison',
              style: TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 20),
            RadioListTile<String>(
              title: const Text('Livraison standard'),
              value: 'Standard',
              groupValue: livraisonSelectionnee,
              onChanged: (value) {
                setState(() {
                  livraisonSelectionnee = value;
                });
              },
            ),
            RadioListTile<String>(
              title: const Text('Livraison express'),
              value: 'Express',
              groupValue: livraisonSelectionnee,
              onChanged: (value) {
                setState(() {
                  livraisonSelectionnee = value;
                });
              },
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: livraisonSelectionnee == null
                  ? null
                  : () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SuiviLivraison(
          typeObjet: widget.typeObjet,
          adresseRecuperation: widget.adresseRecuperation,
          adresseLivraison: widget.adresseLivraison,
          typeLivraison: livraisonSelectionnee!,
        ),
      ),
    );
  },
              child: const Text('Continuer'),
            ),
          ],
        ),
      ),
    );
  }
}