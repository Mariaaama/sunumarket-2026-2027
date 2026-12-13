// Partie 5 : Les structures de contrôle
import 'donnees.dart';

// ---------- Exercice 5.1 ----------
String badgePrix(double prix) {
  if (prix < 20) {
    return 'Petit prix';
  } else if (prix < 100) {
    return 'Prix moyen';
  } else {
    return 'Premium';
  }
}

// ---------- Exercice 5.2 : ternaire ----------
double fraisLivraison(double totalPanier) => totalPanier >= 50 ? 0 : 5;

// ---------- Exercice 5.4 : switch ----------
double reductionPromo(String code, double sousTotal) {
  switch (code) {
    case 'BIENVENUE':
      return sousTotal * 0.10;
    case 'TABASKI':
      return sousTotal * 0.20;
    case 'SUNU5':
      return 5;
    default:
      print('Code promo invalide');
      return 0;
  }
}

void main() {
  // 5.1
  for (final p in catalogue) {
    print('${p['title']} : ${badgePrix(p['price'] as double)}');
  }

  // 5.2
  print('Livraison pour 30 € : ${fraisLivraison(30)} €'); // 5
  print('Livraison pour 120 € : ${fraisLivraison(120)} €'); // 0

  // 5.3 : for classique
  for (int i = 0; i < catalogue.length; i++) {
    print('${i + 1}. ${catalogue[i]['title']}');
  }

  // for-in : compter les notes >= 4
  int nbBienNotes = 0;
  for (final p in catalogue) {
    if ((p['rating'] as double) >= 4) {
      nbBienNotes++;
    }
  }
  print('Produits notés 4 ou plus : $nbBienNotes'); // 3

  // while : stock de 5, chaque client en achète 2
  int stock = 5;
  while (stock >= 2) {
    stock -= 2;
    print('Un client achète 2 : il reste $stock en stock');
  }
  print('Rupture de stock');

  // 5.4
  print(reductionPromo('BIENVENUE', 100)); // 10.0
  print(reductionPromo('TABASKI', 100)); // 20.0
  print(reductionPromo('SUNU5', 100)); // 5.0
  print(reductionPromo('BONJOUR', 100)); // Code promo invalide, puis 0.0
}
