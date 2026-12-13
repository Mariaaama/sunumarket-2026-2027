// Partie 4 : Les fonctions
import 'donnees.dart';

// ---------- Exercice 4.1 ----------
double totalLigne(double prix, int quantite) {
  return prix * quantite;
}

// ---------- Exercice 4.2 : fonction fléchée ----------
int convertirEnFcfa(double prixEuro) => (prixEuro * tauxFcfaGlobal).round();

// ---------- Exercice 4.3 : paramètres nommés avec valeur par défaut ----------
String formaterPrix(double montant, {String devise = '€', int decimales = 2}) {
  return '${montant.toStringAsFixed(decimales)} $devise';
}

// ---------- Exercice 4.4 : required ----------
double appliquerRemise({required double prix, double pourcentage = 10}) {
  return prix - (prix * pourcentage / 100);
}

// ---------- Exercice 4.5 : paramètre positionnel optionnel ----------
String messageBienvenue(String prenom, [String? ville]) {
  if (ville == null) {
    return 'Bienvenue sur SunuMarket, $prenom !';
  }
  return 'Bienvenue sur SunuMarket, $prenom de $ville !';
}

// ---------- Exercice 4.6 : fonction passée en argument ----------
List<Map<String, dynamic>> filtrer(
  List<Map<String, dynamic>> produits,
  bool Function(Map<String, dynamic>) critere,
) {
  final resultat = <Map<String, dynamic>>[];
  for (final p in produits) {
    if (critere(p)) {
      resultat.add(p);
    }
  }
  return resultat;
}

void main() {
  // 4.1
  print('3 t-shirts : ${totalLigne(22.3, 3).toStringAsFixed(2)} €');

  // 4.2
  print(convertirEnFcfa(109.95)); // 72122

  // 4.3
  print(formaterPrix(22.3)); // 22.30 €
  print(formaterPrix(14628, devise: 'FCFA', decimales: 0)); // 14628 FCFA

  // 4.4
  print(appliquerRemise(prix: 64.0).toStringAsFixed(2)); // 57.60
  print(appliquerRemise(prix: 55.99, pourcentage: 20).toStringAsFixed(2)); // 44.79
  // ✍️ Réponse : appliquerRemise() sans argument ne compile pas : prix est
  // marqué required, Dart exige de le fournir (erreur : "The named parameter
  // 'prix' is required, but there's no corresponding argument").

  // 4.5
  print(messageBienvenue('Awa'));
  print(messageBienvenue('Awa', 'Thiès'));

  // 4.6 : fonctions anonymes
  final moinsDe100 = catalogue.where((p) => (p['price'] as double) < 100).toList();
  print('Moins de 100 € :');
  for (final p in moinsDe100) {
    print(' - ${p['title']}');
  }

  final titresMajuscules = catalogue.map((p) => (p['title'] as String).toUpperCase()).toList();
  print(titresMajuscules);

  final total = catalogue.fold<double>(0, (somme, p) => somme + (p['price'] as double));
  print('Valeur totale : ${total.toStringAsFixed(2)} €'); // 1056.24
  print('Prix moyen : ${(total / catalogue.length).toStringAsFixed(2)} €'); // 176.04

  // Filtre avec critère passé en argument
  final electronics = filtrer(catalogue, (p) => p['category'] == 'electronics');
  print('Electronics : ${electronics.map((p) => p['title']).toList()}');
  final bienNotes = filtrer(catalogue, (p) => (p['rating'] as double) >= 4);
  print('Note >= 4 : ${bienNotes.map((p) => p['title']).toList()}');
}
