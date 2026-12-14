class PrimeFactors {
  List<int> factors(int number) {
    List<int> primeFactors = List.empty(growable: true);
    int potentialFactor = 2;
    while (number > 1) {
      if (number % potentialFactor == 0) {
        primeFactors.add(potentialFactor);
        number ~/= potentialFactor;
      } else {
        potentialFactor++;
      }
    }
    return primeFactors;
  }
}
