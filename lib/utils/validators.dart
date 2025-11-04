bool isPhoneValid(String v) {
  final s = v.replaceAll(' ', '');
  return s.isNotEmpty && s.length >= 7;
}
