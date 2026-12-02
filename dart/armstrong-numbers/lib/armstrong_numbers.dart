class ArmstrongNumbers {
  bool isArmstrongNumber(String str) {
    int amountOfDigits = str.length;
    BigInt s = BigInt.from(0);
    for (String dstr in str.split('')) {
      BigInt d = BigInt.parse(dstr);
      BigInt dpowered = d.pow(amountOfDigits);
      s += dpowered;
    }
    return s == BigInt.parse(str);
  }
}
