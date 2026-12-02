/// Turns a number into short text like 950, 1.2K or 3.4M.
String formatCount(int value) {
  String short(double n, String unit) {
    final text = n.toStringAsFixed(1);
    return '${text.endsWith('.0') ? text.substring(0, text.length - 2) : text}$unit';
  }

  if (value >= 1000000) return short(value / 1000000, 'M');
  if (value >= 1000) return short(value / 1000, 'K');
  return value.toString();
}
