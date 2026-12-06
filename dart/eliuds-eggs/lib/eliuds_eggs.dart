class EggCounter {
  int count(int eggs) {
    int ones = 0;
    while (eggs > 0) {
      ones += eggs & 1;
      eggs >>= 1;
    }
    return ones;
  }
}
