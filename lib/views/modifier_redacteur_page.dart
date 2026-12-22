import 'package:flutter/material.dart';
import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';
import '../widgets/dialogues.dart';
import '../widgets/formulaire_redacteur.dart';

class ModifierRedacteurPage extends StatefulWidget {
  final Redacteur redacteur;
  final RedacteurController controller;
  const ModifierRedacteurPage(
      {super.key, required this.redacteur, required this.controller});

  @override
  State<ModifierRedacteurPage> createState() => _ModifierRedacteurPageState();
}

class _ModifierRedacteurPageState extends State<ModifierRedacteurPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nomController;
  late final TextEditingController _specialiteController;
  bool _enCours = false;

  @override
  void initState() {
    super.initState();
    _nomController = TextEditingController(text: widget.redacteur.nom);
    _specialiteController = TextEditingController(text: widget.redacteur.specialite);
  }

  Future<void> _enregistrerModifications() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _enCours = true);
    try {
      await widget.controller.modifierRedacteur(widget.redacteur.id,
          _nomController.text.trim(), _specialiteController.text.trim());
      if (!mounted) return;
      await afficherMessage(context, 'Succès', 'Rédacteur modifié avec succès !');
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) await afficherMessage(context, 'Erreur', 'Modification impossible : $e');
    } finally {
      if (mounted) setState(() => _enCours = false);
    }
  }

  @override
  void dispose() {
    _nomController.dispose();
    _specialiteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Modifier le Rédacteur')),
      body: Form(
        key: _formKey,
        child: ListView(padding: const EdgeInsets.all(16), children: [
          ChampRedacteur(controleur: _nomController, libelle: 'Nom', icone: Icons.person),
          ChampRedacteur(
              controleur: _specialiteController, libelle: 'Spécialité', icone: Icons.work),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(48)),
            onPressed: _enCours ? null : _enregistrerModifications,
            child: const Text('Enregistrer les modifications'),
          ),
        ]),
      ),
    );
  }
}
