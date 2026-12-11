// Implement a custom InvalidNucleotideException exception
class InvalidNucleotideException implements Exception {}

class NucleotideCount {
  count(String dnaSequence) {
    var result = Map.of({'A': 0, 'C': 0, 'G': 0, 'T': 0});
    for (var dnaElem in dnaSequence.split('')) {
      if (result.containsKey(dnaElem)) {
        var oldVal = result[dnaElem];
        if (oldVal != null) {
          result[dnaElem] = oldVal + 1;
        }
      } else {
        throw InvalidNucleotideException();
      }
    }
    return result;
  }
}
