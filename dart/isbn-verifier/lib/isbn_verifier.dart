bool isValid(String isbnString) {
  String cleared = isbnString.replaceAll('-', '');

  if (cleared.length != 10) {
    return false;
  }

  int v = 10;
  int sum = 0;
  for (String dstr in cleared.split('')) {
    int? d = int.tryParse(dstr);
    if (d == null) {
      if (dstr == 'X' && cleared.indexOf('X') == 9) {
        d = 10;
      } else {
        return false;
      }
    }
    sum += d * v;
    v--;
  }
  return sum % 11 == 0;
}
