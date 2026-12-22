import 'package:flutter/material.dart';
import '../controllers/redacteur_controller.dart';
import '../widgets/dialogues.dart';
import '../widgets/formulaire_redacteur.dart';

class AjoutRedacteurPage extends StatefulWidget {
  final RedacteurController controller;
  const AjoutRedacteurPage({super.key, required this.controller});

  @override
  State<AjoutRedacteurPage> createState() => _AjoutRedacteurPageState();
}

class _AjoutRedacteurPageState extends State<AjoutRedacteurPage> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _specialiteController = TextEditingController();
  final stylebouton = ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFFE03E7E),
      foregroundColor: Colors.white,
      minimumSize: const Size.fromHeight(48));
  bool _enCours = false;

  Future<void> _ajouterRedacteur() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _enCours = true);
    try {
      await widget.controller.ajouterRedacteur(
          _nomController.text.trim(), _specialiteController.text.trim());
      if (!mounted) return;
      await _afficherSuccesDialog();
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) await afficherMessage(context, 'Erreur', 'Ajout impossible : $e');
    } finally {
      if (mounted) setState(() => _enCours = false);
    }
  }

  Future<void> _afficherSuccesDialog() =>
      afficherMessage(context, 'Succès', 'Rédacteur ajouté avec succès !');

  @override
  void dispose() {
    _nomController.dispose();
    _specialiteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajouter un Rédacteur')),
      body: Form(
        key: _formKey,
        child: ListView(padding: const EdgeInsets.all(16), children: [
          ChampRedacteur(controleur: _nomController, libelle: 'Nom', icone: Icons.person),
          ChampRedacteur(
              controleur: _specialiteController, libelle: 'Spécialité', icone: Icons.work),
          ElevatedButton(
            style: stylebouton,
            onPressed: _enCours ? null : _ajouterRedacteur,
            child: const Text('Ajouter le rédacteur'),
          ),
        ]),
      ),
    );
  }
}
