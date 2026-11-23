class Pangram {
  static const asciiLowercase = "abcdefghijklmnoprstuwxyz";
  bool isPangram(String sentence) {
    return asciiLowercase.split('').every(
      (letterInAlphabet) => sentence.toLowerCase().contains(letterInAlphabet));
  }
}
