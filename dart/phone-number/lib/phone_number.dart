class PhoneNumber {
  String clean(String input) {

    if (input.contains(RegExp(r'[a-zA-Z]'))) {
      throw FormatException('letters not permitted');
    }
    if (input.contains(RegExp(r'[@:!,]'))) {
      throw FormatException('punctuations not permitted');
    }

    String result = '';
    for (String ch in input.split('')) {
      if (ch == ' ' || ch == '.' || ch == '(' || ch == ')' || ch == '-' || ch == '+') {
        continue;
      } else {
        result += ch;
      }
    }
    
    if (result.length <= 9) {
      throw FormatException('must not be fewer than 10 digits');
    }
    if (result.length > 11) {
      throw FormatException('must not be greater than 11 digits');
    }
    if (result.length == 11) {
      if (result[0] != '1') {
        throw FormatException('11 digits must start with 1');
      } else {
        String areaCodeStart = result[1];
        if (areaCodeStart == '0') {
            throw FormatException('area code cannot start with zero');
        }

        if (areaCodeStart == '1') {
            throw FormatException('area code cannot start with one');
        }

        String exchangeCodeStart = result[4];
        if (exchangeCodeStart == '0') {
            throw FormatException('exchange code cannot start with zero');
        }

        if (exchangeCodeStart == '1') {
            throw FormatException('exchange code cannot start with one');
        }


        return result.substring(1);
      }
    }

    String areaCodeStart = result[0];
    if (areaCodeStart == '0') {
        throw FormatException('area code cannot start with zero');
    }

    if (areaCodeStart == '1') {
        throw FormatException('area code cannot start with one');
    }

    String exchangeCodeStart = result[3];
    if (exchangeCodeStart == '0') {
        throw FormatException('exchange code cannot start with zero');
    }

    if (exchangeCodeStart == '1') {
        throw FormatException('exchange code cannot start with one');
    }

    return result;
  }
}
