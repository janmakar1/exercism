class RnaTranscription {
  String convert(String input) {
    if (input == 'G') {
      return 'C';
    } else if (input == 'C') {
      return 'G';
    } else if (input == 'T') {
      return 'A';
    } else if (input == 'A') {
      return 'U';
    }
    return '';
  }

  String toRna(String dnaStrand) {
    String rna = "";
    for (String ch in dnaStrand.split('')) {
      rna += convert(ch);
    }
    return rna;
  }
}
