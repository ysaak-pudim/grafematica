extension StringSugarExtension on String {
  List<String> ssplit(String pattern) {
    if (contains(pattern)) {
      return split(pattern);
    } else {
      return [this];
    }
  }
}
