import 'package:flutter/material.dart';

/// Champs communs a l'ajout et a la modification.
class ChampRedacteur extends StatelessWidget {
  final TextEditingController controleur;
  final String libelle;
  final IconData icone;

  const ChampRedacteur(
      {super.key, required this.controleur, required this.libelle, required this.icone});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controleur,
        decoration: InputDecoration(labelText: libelle, prefixIcon: Icon(icone)),
        validator: (v) =>
            v == null || v.trim().isEmpty ? 'Ce champ est obligatoire' : null,
      ),
    );
  }
}
