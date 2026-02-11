import 'package:app3_dbe6/page/page_acceuil.dart';
import 'package:app3_dbe6/page/page_parametres.dart';
import 'package:app3_dbe6/page/page_profil.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(MonApplication());
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Première application',
      home: PageAcceuil (),
      //Paramétré les routes
      routes: {
        '/acceuil':(context)=>PageAcceuil(),
        '/profil':(context)=>PageProfil(),
        '/parametres':(context)=>PageParametres()
      },
      //Retour à la page d'accueil en cas de route inconnue
      onUnknownRoute: (context)=>MaterialPageRoute(
        builder: (context)=> PageAcceuil(),
      ),
    );
  }
}