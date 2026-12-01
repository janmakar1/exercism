class HighScores {
  List<int> scores;
  List<int> sorted = [];
  
  HighScores(this.scores) {
    this.sorted = List.of(this.scores);
    this.sorted.sort();
  }

  int latest() {
    return this.scores.last;
  }

  int personalBest() {
    return this.sorted.last;
  }

  List<int> personalTopThree() {
    return this.sorted.reversed.take(3).toList();
  }
}
