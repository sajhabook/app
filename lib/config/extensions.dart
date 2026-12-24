extension StringFormattingX on String {
  String get capitalizeFirst {
    final trimmed = trim();
    if (trimmed.isEmpty) return '';
    return '${trimmed[0].toUpperCase()}${trimmed.substring(1)}';
  }
}

String currencySymbolFor(String currency) {
  switch (currency.trim().toUpperCase()) {
    case 'NPR':
      return 'रु';
    case 'INR':
      return '₹';
    case 'USD':
      return r'$';
    case 'GBP':
      return '£';
    case 'EUR':
      return '€';
    case 'AUD':
      return r'A$';
    case 'CAD':
      return r'C$';
    case 'SGD':
      return r'S$';
    case 'MYR':
      return 'RM';
    case 'JPY':
      return '¥';
    default:
      final code = currency.trim().toUpperCase();
      return code.isEmpty ? 'NPR' : code;
  }
}

extension MoneyFormattingX on num {
  String formatMoney({String currency = 'NPR'}) {
    final rounded = round();
    final symbol = currencySymbolFor(currency);
    return '$symbol $rounded';
  }

  String toNpr({String currency = 'NPR'}) => formatMoney(currency: currency);
}
