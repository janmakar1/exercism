import 'dart:math';

class Darts {
  static double hypot(num x, num y) {
    return sqrt(x * x + y * y);
  }

  int score(num x, num y) {
    var hy = hypot(x, y);

    if (hy <= 1) {
      return 10;
    } else if (hy <= 5) {
      return 5;
    } else if (hy <= 10) {
      return 1;
    } else {
      return 0;
    }
  }
}
