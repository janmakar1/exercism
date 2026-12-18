class SecretHandshake {
  final map = {
    1: 'wink',
    2: 'double blink',
    4: 'close your eyes',
    8: 'jump',
    16: 'reverse',
  };

  List<String> commands(int number) {
    List<String> result = [];

    for(int n in map.keys) {
      if (n == 16 && number & n == n) {
        result = result.reversed.toList();
      } else {
        if (number & n == n) {
          result.add(map[n]!);
        }
      }
    }
    return result;
  }
}
