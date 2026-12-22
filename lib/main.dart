import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'views/page_accueil.dart';

const rose = Color(0xFFE03E7E);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MonApplication());
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magazine Infos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: rose),
        appBarTheme: const AppBarTheme(
            backgroundColor: rose, foregroundColor: Colors.white, centerTitle: true),
        inputDecorationTheme: const InputDecorationTheme(border: OutlineInputBorder()),
      ),
      home: const PageAccueil(),
    );
  }
}
