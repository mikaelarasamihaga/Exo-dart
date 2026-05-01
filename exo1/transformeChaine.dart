// Exercice 2 : transformation de chaîne
String transformer(String texte) {
  List<String> chiffres = [];

  // 1. Récupérer tous les chiffres
  for (var c in texte.split('')) {
    if ("0123456789".contains(c)) {
      chiffres.add(c);
    }
  }

  // 2. Inverser les chiffres
  chiffres = chiffres.reversed.toList();
  int i = 0;

  String resultat = "";

  // 3. Transformer la chaîne
  for (var c in texte.split('')) {

    // minuscule → MAJUSCULE
    if (c == c.toLowerCase() && c != c.toUpperCase()) {
      resultat += c.toUpperCase();
    }

    // MAJUSCULE → minuscule
    else if (c == c.toUpperCase() && c != c.toLowerCase()) {
      resultat += c.toLowerCase();
    }

    // chiffre → chiffre inversé
    else if ("0123456789".contains(c)) {
      resultat += chiffres[i];
      i++;
    }

    // caractère spécial → inchangé
    else {
      resultat += c;
    }
  }

  return resultat;
}


void main() {
  print(transformer("AbC123!")); // aBc321!
}