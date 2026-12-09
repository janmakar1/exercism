class Anagram {
  String normalise(String target) {
    List targetList = target.toLowerCase().split('');
    targetList.sort((a, b) => a.compareTo(b));
    String targetNormalised = targetList.join();

    return targetNormalised;
  }

  bool isAnagram(String target, String other) {
    if (target.toLowerCase() == other.toLowerCase()) {
      return false;
    }

    String targetNormalised = normalise(target);
    String otherNormalised = normalise(other);

    return targetNormalised == otherNormalised;
  }

  List<String> findAnagrams(String target, List<String> candidates) {
    List<String> result = List.empty(growable: true);
    for (String candidate in candidates) {
      if (isAnagram(target, candidate)) {
        result.add(candidate);
      }
    }
    return result;
  }
}
