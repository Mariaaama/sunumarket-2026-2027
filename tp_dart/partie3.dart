// Partie 3 : Les lists et les map
import 'donnees.dart';

void main() {
  // ---------- Exercice 3.1 : Les catégories ----------
  List<String> categories = ['electronics', 'jewelery', "men's clothing", "women's clothing"];
  print('Nombre : ${categories.length}');
  print('Première : ${categories.first}');
  print('Dernière : ${categories.last}');
  categories.add('alimentation');
  print('Contient jewelery ? ${categories.contains('jewelery')}');
  categories.remove("women's clothing");
  print(categories);

  // ---------- Exercice 3.2 : Un produit sous forme de map ----------
  Map<String, dynamic> produit = {
    'id': 1,
    'title': 'Fjallraven Backpack',
    'price': 109.95,
    'category': "men's clothing",
    'rating': 3.9,
  };
  print('${produit['title']} : ${produit['price']} €');
  produit['price'] = 99.95;
  produit['stock'] = 12;
  print('Clé description ? ${produit.containsKey('description')}');
  produit.forEach((cle, valeur) {
    print('$cle -> $valeur');
  });

  // ---------- Exercice 3.3 : Afficher le catalogue ----------
  for (int i = 0; i < catalogue.length; i++) {
    final p = catalogue[i];
    final prix = (p['price'] as double).toStringAsFixed(2);
    print('${i + 1}. ${p['title']} : $prix €');
  }

  // ---------- Exercice 3.4 : L'opérateur spread (...) ----------
  final nouveautes = [
    {'id': 7, 'title': 'Rain Jacket Women', 'price': 39.99, 'category': "women's clothing", 'rating': 3.8},
    {'id': 8, 'title': 'Silver Ring', 'price': 10.99, 'category': 'jewelery', 'rating': 3.0},
  ];
  final catalogueComplet = [...nouveautes, ...catalogue];
  print('Taille : ${catalogueComplet.length}'); // 8
}
