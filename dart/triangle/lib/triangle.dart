class Triangle {
  bool notZeros(num a, num b, num c) {
    return a != 0 && b != 0 && c != 0;
  }

  bool triangleConditionSatisfied(num a, num b, num c) {
    return notZeros(a, b, c) && a + b >= c && b + c >= a && a + c >= b;
  }

  bool equilateral(num a, num b, num c) {
    final list = List<num>.of([a, b, c]);
    return triangleConditionSatisfied(a, b, c) && Set.of(list).length == 1;
  }

  bool isosceles(num a, num b, num c) {
    final list = List<num>.of([a, b, c]);
    return triangleConditionSatisfied(a, b, c) && Set.of(list).length <= 2;
  }

  bool scalene(num a, num b, num c) {
    final list = List<num>.of([a, b, c]);
    return triangleConditionSatisfied(a, b, c) && Set.of(list).length == 3;
  }
}
