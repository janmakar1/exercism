class Bob {
  String response(String input) {
    if (isYelling(input) && isQuestion(input)) {
      return 'Calm down, I know what I\'m doing!';
    } else if (isYelling(input)) {
      return 'Whoa, chill out!';
    } else if (isQuestion(input)) {
      return 'Sure.';
    } else if (isWhitespace(input)) {
      return 'Fine. Be that way!';
    } else {
      return 'Whatever.';
    }
  }

  bool isWhitespace(String input) {
    return input.trim() == '';
  }

  bool isQuestion(String input) {
    return input.trim().endsWith('?');
  }

  bool isYelling(String input) {
    return input == input.toUpperCase() && input.contains(RegExp(r'[a-zA-Z]'));
  }
}
