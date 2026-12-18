import 'currency_format_options.dart';
import 'currency_symbols.dart';

/// Parses formatted currency strings back into numeric values.
class CurrencyParser {
  CurrencyParser._();

  static final _compactAmount = RegExp(r'^(\d+(?:\.\d+)?)([KMBT])$');
  static const _multipliers = {'K': 1e3, 'M': 1e6, 'B': 1e9, 'T': 1e12};

  /// Attempts to parse [formatted] into a [double].
  ///
  /// Returns `null` if the string cannot be parsed.
  static double? parse(
    String formatted, {
    CurrencyFormatOptions options = const CurrencyFormatOptions(),
  }) {
    var value = formatted.trim();
    if (value.isEmpty) {
      return null;
    }

    var isNegative = false;
    if (value.startsWith('-')) {
      isNegative = true;
      value = value.substring(1).trim();
    } else if (value.startsWith('+')) {
      value = value.substring(1).trim();
    } else if (value.startsWith('(') && value.endsWith(')')) {
      isNegative = true;
      value = value.substring(1, value.length - 1).trim();
    }

    final symbol =
        options.symbol ?? CurrencySymbols.symbolFor(options.currencyCode);
    if (options.useSymbol && symbol.isNotEmpty) {
      if (options.symbolOnLeft && value.startsWith(symbol)) {
        value = value.substring(symbol.length).trim();
      } else if (!options.symbolOnLeft && value.endsWith(symbol)) {
        value = value.substring(0, value.length - symbol.length).trim();
      }
    }

    // Compact output uses a decimal point regardless of the display locale.
    final compact = _compactAmount.firstMatch(value);
    if (compact != null) {
      final amount = double.parse(compact[1]!) * _multipliers[compact[2]]!;
      return isNegative ? -amount : amount;
    }

    value = value.replaceAll(symbol, '').trim();

    for (final code in CurrencySymbols.supportedCodes) {
      value = value.replaceAll(CurrencySymbols.symbolFor(code), '').trim();
    }

    value = value.replaceAll(RegExp(r'[^\d.,\-]'), '');

    if (value.isEmpty) {
      return null;
    }

    final parsed = _parseNumeric(value);
    if (parsed == null) {
      return null;
    }

    return isNegative ? -parsed : parsed;
  }

  static double? _parseNumeric(String value) {
    final commaCount = ','.allMatches(value).length;
    final dotCount = '.'.allMatches(value).length;

    String normalized;
    if (commaCount > 0 && dotCount > 0) {
      final lastComma = value.lastIndexOf(',');
      final lastDot = value.lastIndexOf('.');
      if (lastComma > lastDot) {
        normalized = value.replaceAll('.', '').replaceAll(',', '.');
      } else {
        normalized = value.replaceAll(',', '');
      }
    } else if (commaCount > 0) {
      normalized = value.replaceAll(',', '.');
    } else {
      normalized = value;
    }

    return double.tryParse(normalized);
  }
}
