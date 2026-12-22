import 'package:flutter/material.dart';

class SectionService extends StatelessWidget {
  const SectionService({super.key});

  Widget _rubrique(String chemin) => Expanded(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(chemin,
              height: 110,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                  height: 110, color: Colors.pink.shade50, child: const Icon(Icons.article))),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(children: [
        _rubrique('assets/images/rubrique1.jpg'),
        const SizedBox(width: 16),
        _rubrique('assets/images/rubrique2.jpg'),
      ]),
    );
  }
}
