import 'package:flutter/material.dart';
import 'adresse_recuperation.dart';

class TypeObjet extends StatefulWidget {
  const TypeObjet({super.key});

  @override
  State<TypeObjet> createState() => _TypeObjetState();
}

class _TypeObjetState extends State<TypeObjet> {
  String? objetSelectionne;

  final List<String> objets = [
    'Document',
    'Petit colis',
    'Grand colis',
    'Autre objet',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Type d'objet"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              'Que souhaitez-vous livrer ?',
              style: TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 20),
            ...objets.map(
              (objet) => ListTile(
                title: Text(objet),
                selected: objetSelectionne == objet,
                trailing: Icon(
                  objetSelectionne == objet
                      ? Icons.check_circle
                      : Icons.circle_outlined,
                ),
                onTap: () {
                  setState(() {
                    objetSelectionne = objet;
                  });
                },
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: objetSelectionne == null
    ? null
    : () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => AdresseRecuperation(
              typeObjet: objetSelectionne!,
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