BigInt square(final int n) {
  if (n <= 0 || n > 64) {
    throw ArgumentError('square must be between 1 and 64');
  }

  return BigInt.two.pow(n - 1);
}

BigInt total() {
  final numbers = List<int>.generate(64, (int index) => index + 1);
  return numbers
      .map((number) => square(number))
      .reduce((value, element) => value + element);
}
