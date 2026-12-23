extension StringFormattingX on String {
  String get capitalizeFirst {
    final trimmed = trim();
    if (trimmed.isEmpty) return '';
    return '${trimmed[0].toUpperCase()}${trimmed.substring(1)}';
  }
}

extension MoneyFormattingX on num {
  String toNpr() {
    final rounded = round();
    return 'NPR $rounded';
  }
}
