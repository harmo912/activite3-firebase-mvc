import 'package:flutter/material.dart';

class SectionIcone extends StatelessWidget {
  const SectionIcone({super.key});

  Widget _element(BuildContext context, IconData icone, String texte) {
    final couleur = Theme.of(context).colorScheme.primary;
    return Column(children: [
      Icon(icone, color: couleur),
      const SizedBox(height: 4),
      Text(texte, style: TextStyle(color: couleur)),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
      _element(context, Icons.phone, 'TEL'),
      _element(context, Icons.email, 'MAIL'),
      _element(context, Icons.share, 'PARTAGE'),
    ]);
  }
}
