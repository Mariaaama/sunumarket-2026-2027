// Partie 2 : Null safety

// Déclarées au niveau du fichier pour pouvoir changer leur valeur et relancer.
String? description;
double? note;

void main() {
  // ---------- Exercice 2.1 : Description facultative ----------
  print(description?.length); // null, sans plantage
  print(description ?? 'Pas de description');

  description = 'Sac à dos pour ordinateur 15 pouces';
  print(description?.length); // maintenant un nombre
  print(description ?? 'Pas de description');

  // ---------- Exercice 2.2 : Note client ----------
  note = null;
  print(note != null ? 'Note : $note/5' : 'Pas encore noté');
  note = 4.5;
  print(note != null ? 'Note : $note/5' : 'Pas encore noté');

  // ---------- Exercice 2.3 : L'opérateur ! ----------
  description = null;
  try {
    print(description!.length);
  } catch (e) {
    print('Erreur : $e');
  }
  // ✍️ Réponse : quand description vaut null, description!.length plante à
  // l'exécution ("Null check operator used on a null value"). Le ! dit au
  // compilateur "fais-moi confiance, ce n'est pas null" : il retire la
  // protection du null safety.
  // On peut l'utiliser sans risque seulement quand on est SÛR que la valeur
  // n'est pas null (par exemple juste après avoir testé if (description != null)
  // ou après lui avoir donné une valeur). Sinon, préférer ?. ou ??.
}
