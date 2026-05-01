void main() {
  List<int> liste = [1, 2, 2, 3, 3, 3];

  int resultat = nombreLePlusFrequent(liste);

  print("Le nombre le plus fréquent est : $resultat");
}

int nombreLePlusFrequent(List<int> liste) {
  Map<int, int> compteur = {};

  for (var n in liste) {
    compteur[n] = (compteur[n] ?? 0) + 1;
  }

  int max = 0;
  int resultat = liste[0];

  compteur.forEach((n, count) {
    if (count > max) {
      max = count;
      resultat = n;
    }
  });

  return resultat;
}