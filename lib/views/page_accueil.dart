import 'package:flutter/material.dart';
import '../controllers/redacteur_controller.dart';
import '../widgets/section_icone.dart';
import '../widgets/section_service.dart';
import '../widgets/section_texte.dart';
import '../widgets/section_titre.dart';
import 'ajout_redacteur_page.dart';
import 'redacteur_info_page.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = RedacteurController();

    void ouvrir(Widget page) {
      Navigator.pop(context); // ferme le Drawer
      Navigator.push(context, MaterialPageRoute(builder: (_) => page));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Magazine Infos'), actions: [
        IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
      ]),
      drawer: Drawer(
        child: ListView(padding: EdgeInsets.zero, children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Theme.of(context).appBarTheme.backgroundColor),
            child: const Text('Magazine Infos',
                style: TextStyle(color: Colors.white, fontSize: 20)),
          ),
          ListTile(
            leading: const Icon(Icons.person_add),
            title: const Text('Ajouter un Rédacteur'),
            onTap: () => ouvrir(AjoutRedacteurPage(controller: controller)),
          ),
          ListTile(
            leading: const Icon(Icons.people),
            title: const Text('Informations des Rédacteurs'),
            onTap: () => ouvrir(RedacteurInfoPage(controller: controller)),
          ),
        ]),
      ),
      body: ListView(children: [
        Image.asset('assets/images/couverture.jpg',
            height: 240,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
                height: 240,
                color: Colors.pink.shade100,
                child: const Icon(Icons.menu_book, size: 80, color: Colors.white))),
        const SectionTitre(),
        const SectionTexte(),
        const SectionIcone(),
        const SectionService(),
      ]),
    );
  }
}
