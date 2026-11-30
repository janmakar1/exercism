class Etl {
  Map<String, int> transform(Map<String, List<String>> input) {
    Map<String, int> output = Map();

    input.forEach((points, listOfLetters) {
      for (String letter in listOfLetters) {
        String smallLetter = letter.toLowerCase();
        output[smallLetter] = int.parse(points);
      }
    });

    return output;
  }
}
