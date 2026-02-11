import 'package:flutter/material.dart';

class PageAcceuil extends StatelessWidget {
  const PageAcceuil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green, //couleur de fond
        foregroundColor: Colors.white, //couleur des écriture
        title: const Text("App Flutter"),
        centerTitle: true,
        //leading: Icon(Icons.person),
        leading: IconButton(
          icon: const Icon(Icons.person),
          tooltip: 'Profil',
          onPressed: () {
            //Naviguer avec option de retour
            Navigator.pushNamed(context, '/profil');
            print('Page de recherche ici');
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: 'Rechercher',
            onPressed: () {
              //Instruction pour naviguer vers la page de recherche
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Paramétre',
            onPressed: () {
              //Instruction pour naviguer vers les paramétres
              print('Page de paramétre ici');
            },
          ),
        ],
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, //L'axe principal
          crossAxisAlignment: CrossAxisAlignment.start, //L'axe secondaire
          mainAxisSize: MainAxisSize.min, //La taille principale
          children: [Text("Bienvenue !!"), Text("Ceci est ma page d'acceuil")],
        ),
      ),
    );
  }
}
