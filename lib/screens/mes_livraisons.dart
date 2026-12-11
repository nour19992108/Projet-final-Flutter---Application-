import 'package:flutter/material.dart';

class MesLivraisons extends StatefulWidget {
  const MesLivraisons({super.key});

  @override
  State<MesLivraisons> createState() =>
      _MesLivraisonsState();
}

class _MesLivraisonsState extends State<MesLivraisons> {
  final List<String> livraisons = [];

  void modifierLivraison([int? index]) async {
    final controller = TextEditingController(
      text: index == null ? '' : livraisons[index],
    );

    final resultat = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(index == null
            ? 'Ajouter une livraison'
            : 'Modifier la livraison'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Adresse de livraison',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                Navigator.pop(
                  context,
                  controller.text.trim(),
                );
              }
            },
            child: const Text('Enregistrer'),
          ),
        ],
      ),
    );

    if (resultat != null && mounted) {
      setState(() {
        if (index == null) {
          livraisons.add(resultat);
        } else {
          livraisons[index] = resultat;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes livraisons'),
      ),
      body: livraisons.isEmpty
          ? const Center(
              child: Text('Aucune livraison'),
            )
          : ListView.builder(
              itemCount: livraisons.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    leading: const Icon(
                      Icons.local_shipping,
                      color: Colors.blue,
                    ),
                    title: Text(livraisons[index]),
                    onTap: () => modifierLivraison(index),
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.delete,
                        color: Colors.red,
                      ),
                      onPressed: () {
                        setState(() {
                          livraisons.removeAt(index);
                        });
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => modifierLivraison(),
        child: const Icon(Icons.add),
      ),
    );
  }
}