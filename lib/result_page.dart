import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final String nom;
  final String prenom;
  final bool isHomme;
  final List<String> langages;

  const ResultPage({
    Key? key,
    required this.nom,
    required this.prenom,
    required this.isHomme,
    required this.langages,
  }) : super(key: key);

  // Fonction utilitaire pour afficher une ligne avec icône + texte
  Widget _buildDataRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.teal),
          const SizedBox(width: 12),
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 18, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }

  // Fonction utilitaire pour afficher une liste avec icône
  Widget _buildListFile(IconData icon, String title, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 10.0, bottom: 8.0),
          child: Row(
            children: [
              Icon(icon, color: Colors.teal),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
        ...items.map(
          (item) => Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 4.0,
              horizontal: 16.0,
            ),
            child: Row(
              children: [
                const Icon(Icons.check_circle, size: 16, color: Colors.green),
                const SizedBox(width: 8),
                Text(
                  item,
                  style: const TextStyle(fontSize: 18, color: Colors.black87),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Synthèse des Données'),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Profil de l\'utilisateur',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                  const Divider(height: 30, thickness: 2, color: Colors.grey),
                  _buildDataRow(Icons.person, 'Nom:', nom),
                  _buildDataRow(Icons.person, 'Prénom:', prenom),
                  _buildDataRow(
                    isHomme ? Icons.male : Icons.female,
                    'Sexe:',
                    isHomme ? 'Homme' : 'Femme',
                  ),
                  if (langages.isNotEmpty)
                    _buildListFile(Icons.code, 'Langages validés:', langages)
                  else
                    const Text(
                      'Aucun langage sélectionné.',
                      style: TextStyle(fontSize: 16, color: Colors.red),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
