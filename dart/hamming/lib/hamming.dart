class Hamming {
  int distance(left, right) {
    if (left.length != right.length) {
      throw new ArgumentError('strands must be of equal length');
    }

    int length = left.length;
    int dist = 0;
    for (int index = 0; index < length; index++) {
      if (left[index] != right[index]) {
        dist = dist + 1;
      }
    }
    return dist;
  }
}
