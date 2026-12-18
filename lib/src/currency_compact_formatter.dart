import 'currency_format_options.dart';
import 'currency_symbols.dart';

/// Formats currency values in compact notation (e.g. $1.2K, €3.5M).
class CurrencyCompactFormatter {
  CurrencyCompactFormatter._();

  static const List<_CompactThreshold> _thresholds = [
    _CompactThreshold(1e12, 'T'),
    _CompactThreshold(1e9, 'B'),
    _CompactThreshold(1e6, 'M'),
    _CompactThreshold(1e3, 'K'),
  ];

  /// Formats [amount] using compact suffixes (K, M, B, T).
  static String format(
    num amount, {
    CurrencyFormatOptions options = const CurrencyFormatOptions(),
    int fractionDigits = 1,
  }) {
    final value = amount.toDouble();
    final isNegative = value < 0;
    final absolute = value.abs();

    if (absolute < 1000) {
      return _applySymbol(
        _formatPlain(absolute, options.decimalDigits),
        isNegative,
        options,
      );
    }

    for (final threshold in _thresholds) {
      if (absolute >= threshold.divisor) {
        final compactValue = absolute / threshold.divisor;
        final fixed = compactValue.toStringAsFixed(fractionDigits);
        final formattedNumber = fixed.contains('.')
            ? fixed.replaceAll(RegExp(r'\.?0+$'), '')
            : fixed;
        final compactAmount = '$formattedNumber${threshold.suffix}';
        return _applySymbol(compactAmount, isNegative, options);
      }
    }

    return _applySymbol(
      _formatPlain(absolute, options.decimalDigits),
      isNegative,
      options,
    );
  }

  static String _formatPlain(double value, int decimalDigits) {
    return value.toStringAsFixed(decimalDigits);
  }

  static String _applySymbol(
    String amount,
    bool isNegative,
    CurrencyFormatOptions options,
  ) {
    final prefix = isNegative
        ? '-'
        : (options.showPlusSign ? '+' : '');
    final symbol = options.useSymbol
        ? (options.symbol ?? CurrencySymbols.symbolFor(options.currencyCode))
        : '';
    final spacer = options.spaceBetweenSymbolAndAmount ? ' ' : '';

    if (!options.useSymbol) {
      return '$prefix$amount';
    }

    if (options.symbolOnLeft) {
      return '$prefix$symbol$spacer$amount';
    }

    return '$prefix$amount$spacer$symbol';
  }
}

class _CompactThreshold {
  const _CompactThreshold(this.divisor, this.suffix);

  final double divisor;
  final String suffix;
}
