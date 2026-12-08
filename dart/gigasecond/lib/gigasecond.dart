DateTime addGigasecondTo(final DateTime dateTime) {
  const gigasecond = Duration(seconds: 1000000000);
  return dateTime.add(gigasecond);
}
