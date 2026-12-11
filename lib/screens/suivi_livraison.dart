import 'package:flutter/material.dart';
import 'livraison_terminee.dart';

class SuiviLivraison extends StatelessWidget {
  final String typeObjet;
  final String adresseRecuperation;
  final String adresseLivraison;
  final String typeLivraison;

  const SuiviLivraison({
    super.key,
    required this.typeObjet,
    required this.adresseRecuperation,
    required this.adresseLivraison,
    required this.typeLivraison,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Suivi de livraison'),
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
              'Livraison en cours',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Text('Objet : $typeObjet'),
            Text('Départ : $adresseRecuperation'),
            Text('Destination : $adresseLivraison'),
            Text('Type : $typeLivraison'),
            const SizedBox(height: 20),
            const LinearProgressIndicator(value: 0.6),
            const SizedBox(height: 20),
            const Text('Votre colis est en route'),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const LivraisonTerminee(),
    ),
  );
},
              child: const Text('Terminer la livraison'),
            ),
          ],
        ),
      ),
    );
  }
}