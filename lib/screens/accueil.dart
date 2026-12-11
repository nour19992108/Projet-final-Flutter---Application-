import 'package:flutter/material.dart';
import 'type_objet.dart';
import 'mes_livraisons.dart';

class Accueil extends StatelessWidget {
  const Accueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TOUT VITE'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.local_shipping,
              size: 100,
              color: Colors.blue,
            ),
            const SizedBox(height: 20),
            const Text(
              'TOUT VITE',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text('On est là pour livrer tout'),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const TypeObjet(),
    ),
  );
},
              child: const Text('Commencer une livraison'),
            ),
          const SizedBox(height: 15),
ElevatedButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const MesLivraisons(),
      ),
    );
  },
  child: const Text('Mes livraisons'),
),],
        ),
      ),
    );
  }
}