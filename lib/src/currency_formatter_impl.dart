import 'package:intl/intl.dart';

import 'currency_compact_formatter.dart';
import 'currency_format_options.dart';
import 'currency_parser.dart';
import 'currency_symbols.dart';

/// Formats numeric values as locale-aware currency strings.
class CurrencyFormatter {
  CurrencyFormatter._();

  /// Formats [amount] as currency using the given [options].
  ///
  /// ```dart
  /// CurrencyFormatter.format(1234.56);
  /// // => '$1,234.56'
  ///
  /// CurrencyFormatter.format(
  ///   1234.56,
  ///   options: CurrencyFormatOptions(currencyCode: 'EUR', locale: 'de_DE'),
  /// );
  /// // => '1.234,56 €'
  /// ```
  static String format(
    num amount, {
    CurrencyFormatOptions options = const CurrencyFormatOptions(),
  }) {
    final value = amount.toDouble();

    if (_shouldUseCustomLayout(options)) {
      return _formatWithCustomLayout(value, options);
    }

    final formatter = NumberFormat.currency(
      locale: options.locale,
      name: options.currencyCode,
      symbol: options.useSymbol
          ? (options.symbol ?? CurrencySymbols.symbolFor(options.currencyCode))
          : '',
      decimalDigits: options.decimalDigits,
    );

    var formatted = formatter.format(value);

    if (options.showPlusSign && value > 0) {
      formatted = '+$formatted';
    }

    if (!options.groupingEnabled) {
      formatted = formatted.replaceAll(
        RegExp(r'(?<=\d)[,\.](?=\d{3}(?:[,\.]|\D|$))'),
        '',
      );
    }

    return formatted;
  }

  /// Formats [amount] in compact notation (e.g. `$1.2K`, `€3.5M`).
  static String formatCompact(
    num amount, {
    CurrencyFormatOptions options = const CurrencyFormatOptions(),
    int fractionDigits = 1,
  }) {
    return CurrencyCompactFormatter.format(
      amount,
      options: options,
      fractionDigits: fractionDigits,
    );
  }

  /// Parses a formatted currency [value] back into a [double].
  ///
  /// Returns `null` when parsing fails.
  static double? parse(
    String value, {
    CurrencyFormatOptions options = const CurrencyFormatOptions(),
  }) {
    return CurrencyParser.parse(value, options: options);
  }

  /// Returns the currency symbol for [currencyCode].
  static String symbolFor(String currencyCode) {
    return CurrencySymbols.symbolFor(currencyCode);
  }

  static bool _shouldUseCustomLayout(CurrencyFormatOptions options) {
    return options.symbol != null ||
        !options.symbolOnLeft ||
        options.spaceBetweenSymbolAndAmount;
  }

  static String _formatWithCustomLayout(
    double value,
    CurrencyFormatOptions options,
  ) {
    final numberFormatter = NumberFormat.decimalPattern(options.locale);
    numberFormatter.minimumFractionDigits = options.decimalDigits;
    numberFormatter.maximumFractionDigits = options.decimalDigits;

    var formattedNumber = numberFormatter.format(value.abs());

    if (!options.groupingEnabled) {
      formattedNumber = formattedNumber.replaceAll(
        RegExp(r'(?<=\d)[,\.](?=\d{3}(?:[,\.]|\D|$))'),
        '',
      );
    }

    final prefix = value < 0
        ? '-'
        : (options.showPlusSign && value > 0 ? '+' : '');

    if (!options.useSymbol) {
      return '$prefix$formattedNumber';
    }

    final symbol =
        options.symbol ?? CurrencySymbols.symbolFor(options.currencyCode);
    final spacer = options.spaceBetweenSymbolAndAmount ? ' ' : '';

    if (options.symbolOnLeft) {
      return '$prefix$symbol$spacer$formattedNumber';
    }

    return '$prefix$formattedNumber$spacer$symbol';
  }
}
