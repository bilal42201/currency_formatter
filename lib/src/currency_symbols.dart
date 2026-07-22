/// Common ISO 4217 currency code to symbol mappings.
class CurrencySymbols {
  CurrencySymbols._();

  static const Map<String, String> _symbols = {
    'USD': r'$',
    'EUR': '€',
    'GBP': '£',
    'JPY': '¥',
    'CNY': '¥',
    'INR': '₹',
    'PKR': '₨',
    'AUD': r'A$',
    'CAD': r'C$',
    'CHF': 'CHF',
    'SEK': 'kr',
    'NOK': 'kr',
    'DKK': 'kr',
    'BRL': r'R$',
    'MXN': r'MX$',
    'KRW': '₩',
    'RUB': '₽',
    'TRY': '₺',
    'AED': 'د.إ',
    'SAR': '﷼',
    'ZAR': 'R',
    'NGN': '₦',
    'BDT': '৳',
    'THB': '฿',
    'SGD': r'S$',
    'HKD': r'HK$',
    'NZD': r'NZ$',
    'PLN': 'zł',
    'CZK': 'Kč',
    'HUF': 'Ft',
    'ILS': '₪',
    'PHP': '₱',
    'MYR': 'RM',
    'IDR': 'Rp',
    'VND': '₫',
  };

  /// Returns the symbol for [currencyCode], or the code itself if unknown.
  static String symbolFor(String currencyCode) {
    return _symbols[currencyCode.toUpperCase()] ?? currencyCode.toUpperCase();
  }

  /// All supported currency codes in this package.
  static List<String> get supportedCodes =>
      _symbols.keys.toList(growable: false);
}
