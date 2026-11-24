class DifferenceOfSquares {
  int squareOfSum(int n) {
    var sum = n * (n + 1) / 2;
    return (sum * sum).round();
  }

  int sumOfSquares(int n) {
    return (n * (n + 1) * (2 * n + 1) / 6).round();
  }

  int differenceOfSquares(int n) {
    return (squareOfSum(n) - sumOfSquares(n)).round();
  }
}
