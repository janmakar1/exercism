class Allergies {
  final allergens = {
    'eggs': 1,
    'peanuts': 2,
    'shellfish': 4,
    'strawberries': 8,
    'tomatoes': 16,
    'chocolate': 32,
    'pollen': 64,
    'cats': 128
  };

  List<String> list(int value) {
    List<String> result = List.empty(growable: true);
    for (String key in allergens.keys) {
      if (allergicTo(key, value)) {
        result.add(key);
      }
    }
    return result;
  }

  bool allergicTo(String allergen, int value) {
    if (allergens.containsKey(allergen)) {
      int allergensValue = allergens[allergen]!;
      int bitAnd = value & allergensValue;
      return bitAnd != 0;
    } else {
      return false;
    }
  }
}
