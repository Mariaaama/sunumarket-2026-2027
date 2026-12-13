// Partie 1 : Variables, types et constantes
void main() {
  // ---------- Exercice 1.1 : Fiche produit ----------
  String titre = 'Fjallraven Backpack';
  double prix = 109.95;
  int stock = 12;
  bool enPromo = true;
  print('$titre : $prix € ($stock en stock)');

  // ---------- Exercice 1.2 : Inférence de type ----------
  var titre2 = 'Fjallraven Backpack';
  var prix2 = 109.95;
  var stock2 = 12;
  var enPromo2 = true;
  print('$titre2 / $prix2 / $stock2 / $enPromo2');

  // prix2 = 'cher';
  // ✍️ Réponse : erreur de compilation ("A value of type 'String' can't be
  // assigned to a variable of type 'double'"). Avec var, Dart déduit le type
  // à la déclaration (ici double) et le type ne change plus ensuite : Dart est
  // typé statiquement. (Seul dynamic permet de changer de type.)

  // ---------- Exercice 1.3 : const ou final ? ----------
  const nomApp = 'SunuMarket';
  // ✍️ const : le nom est connu et fixe dès l'écriture du code (compilation).
  const tauxFcfa = 655.957;
  // ✍️ const : c'est une valeur fixe (parité fixe) connue à la compilation.
  final dateCommande = DateTime.now();
  // ✍️ final : la valeur est donnée une seule fois, mais seulement à l'exécution.
  // dateCommande ne peut pas être const car DateTime.now() dépend du moment où
  // le programme tourne : sa valeur n'est pas connue à la compilation.
  print('$nomApp - taux $tauxFcfa - commande du $dateCommande');

  // ---------- Exercice 1.4 : Prix en FCFA ----------
  int prixFcfa = (prix * tauxFcfa).round();
  print('Prix : $prix € soit $prixFcfa FCFA');

  // ---------- Exercice 1.5 : Étiquette multiligne ----------
  print('''
==== $nomApp ====
$titre
Prix : $prix €
En promo : $enPromo
====================''');
}
