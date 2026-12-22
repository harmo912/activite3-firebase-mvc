import 'package:flutter/material.dart';
import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';
import '../widgets/dialogues.dart';

class SupprimerRedacteurPage extends StatelessWidget {
  final Redacteur redacteur;
  final RedacteurController controller;
  const SupprimerRedacteurPage(
      {super.key, required this.redacteur, required this.controller});

  Future<void> _supprimer(BuildContext context) async {
    try {
      await controller.supprimerRedacteur(redacteur.id);
      if (!context.mounted) return;
      await afficherMessage(context, 'Suppression réussie',
          'Le rédacteur "${redacteur.nom}" a été supprimé.');
      if (context.mounted) Navigator.pop(context);
    } catch (e) {
      if (context.mounted) {
        await afficherMessage(context, 'Erreur', 'Suppression impossible : $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Supprimer le Rédacteur'), backgroundColor: Colors.red),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Icon(Icons.warning_amber, size: 72, color: Colors.red),
          const SizedBox(height: 16),
          Text('Voulez-vous vraiment supprimer le rédacteur "${redacteur.nom}" ?',
              textAlign: TextAlign.center),
          Text('Spécialité : ${redacteur.specialite}',
              style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(48)),
            onPressed: () => _supprimer(context),
            icon: const Icon(Icons.delete),
            label: const Text('Supprimer le rédacteur'),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
        ]),
      ),
    );
  }
}
