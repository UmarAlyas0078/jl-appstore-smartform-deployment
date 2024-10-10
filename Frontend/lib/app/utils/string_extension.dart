
extension StringExtensions on String {
  String? getFirstAlphabet() {
    // Use regular expression to find the first alphabet character
    RegExp alphabetRegExp = RegExp(r'[A-Za-z]');
    Match? match = alphabetRegExp.firstMatch(this);

    // If a match is found, return the first alphabet character, otherwise return null
    return match?.group(0);
  }
}

extension DateParsing on String? {
  DateTime parseToDate() {
    if (this != null && this!.isNotEmpty) {
      return DateTime.parse(this!);
    } else {
      return DateTime.now();
    }
  }
}

extension StringCleaner on String {
  String cleanText() {
    return split(',')
        .map((part) => part.trim())
        .where((part) => part.isNotEmpty)
        .join(', ');
  }
}
