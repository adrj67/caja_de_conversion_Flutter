double parseCurrency(String text) {
  if (text.isEmpty) return 0.0;

  return double.parse(
    text
        .replaceAll('.', '')
        .replaceAll(',', '.')
        .replaceAll(RegExp(r'[^\d.]'), ''),
  );
}
