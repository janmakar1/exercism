class CollatzConjecture {
  int steps(int n) {
    if (n <= 0) {
      throw ArgumentError('Only positive integers are allowed');
    }
    if (n == 1) {
      return 0;
    }
    var _steps = 0;
    while (n > 1) {
      if (n.isEven) {
        n = (n / 2).toInt();
      } else {
        n = n * 3 + 1;
      }
      _steps += 1;
    }
    return _steps;
  }
}
