class ResistorColorDuo {
  final colors = [
    "black",
    "brown",
    "red",
    "orange",
    "yellow",
    "green",
    "blue",
    "violet",
    "grey",
    "white"
  ];

  int value(List<String> _colors) {
    return colors.indexOf(_colors[0]) * 10 + colors.indexOf(_colors[1]);
  }
}
