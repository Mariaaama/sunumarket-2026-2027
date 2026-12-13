// Partie 6 : Mini-projet, le panier SunuMarket en console
import 'donnees.dart';
import 'partie4.dart' show convertirEnFcfa;
import 'partie5.dart' show fraisLivraison, reductionPromo;

// Le panier : id du produit -> quantité
Map<int, int> panier = {};

Map<String, dynamic>? trouverProduit(int id) {
  for (final p in catalogue) {
    if (p['id'] == id) {
      return p;
    }
  }
  return null;
}

void ajouterAuPanier(Map<int, int> panier, int idProduit, {int quantite = 1}) {
  if (trouverProduit(idProduit) == null) {
    print('Produit introuvable');
    return;
  }
  panier[idProduit] = (panier[idProduit] ?? 0) + quantite;
}

void retirerDuPanier(Map<int, int> panier, int idProduit) {
  final quantite = panier[idProduit];
  if (quantite == null) {
    return;
  }
  if (quantite <= 1) {
    panier.remove(idProduit);
  } else {
    panier[idProduit] = quantite - 1;
  }
}

double sousTotal(Map<int, int> panier) {
  double somme = 0;
  panier.forEach((id, quantite) {
    final produit = trouverProduit(id);
    if (produit != null) {
      somme += (produit['price'] as double) * quantite;
    }
  });
  return somme;
}

void afficherRecu(Map<int, int> panier, {String? codePromo}) {
  print('==== Reçu SunuMarket ====');
  panier.forEach((id, quantite) {
    final produit = trouverProduit(id);
    if (produit != null) {
      final ligne = (produit['price'] as double) * quantite;
      print('${produit['title']} x$quantite : ${ligne.toStringAsFixed(2)} €');
    }
  });

  final st = sousTotal(panier);
  print('Sous-total : ${st.toStringAsFixed(2)} €');

  final reduction = codePromo == null ? 0.0 : reductionPromo(codePromo, st);
  if (codePromo != null) {
    print('Réduction ($codePromo) : -${reduction.toStringAsFixed(2)} €');
  }

  // La livraison se calcule sur le montant après réduction
  final apresReduction = st - reduction;
  final livraison = fraisLivraison(apresReduction);
  print('Livraison : ${livraison == 0 ? 'offerte' : '${livraison.toStringAsFixed(2)} €'}');

  final total = apresReduction + livraison;
  print('Total : ${total.toStringAsFixed(2)} € soit ${convertirEnFcfa(total)} FCFA');
  print('=========================');
}

void main() {
  ajouterAuPanier(panier, 1);
  ajouterAuPanier(panier, 2, quantite: 3);
  ajouterAuPanier(panier, 5, quantite: 2);
  ajouterAuPanier(panier, 5); // 3e disque dur
  retirerDuPanier(panier, 5); // on en retire un
  ajouterAuPanier(panier, 42); // Produit introuvable
  afficherRecu(panier, codePromo: 'TABASKI');

  // ---------- Bonus : les 3 produits les moins chers ----------
  final copie = [...catalogue];
  copie.sort((a, b) => (a['price'] as double).compareTo(b['price'] as double));
  print('Les 3 moins chers :');
  for (final p in copie.take(3)) {
    print(' - ${p['title']} : ${(p['price'] as double).toStringAsFixed(2)} €');
  }
}
