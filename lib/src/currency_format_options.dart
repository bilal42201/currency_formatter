/// Configuration options for [CurrencyFormatter].
class CurrencyFormatOptions {
  /// Creates currency formatting options.
  ///
  /// Defaults to US English locale with USD currency.
  const CurrencyFormatOptions({
    this.locale = 'en_US',
    this.currencyCode = 'USD',
    this.symbol,
    this.decimalDigits = 2,
    this.useSymbol = true,
    this.showPlusSign = false,
    this.groupingEnabled = true,
    this.symbolOnLeft = true,
    this.spaceBetweenSymbolAndAmount = false,
  });

  /// BCP 47 locale tag (e.g. `en_US`, `de_DE`, `fr_FR`).
  final String locale;

  /// ISO 4217 currency code (e.g. `USD`, `EUR`, `GBP`).
  final String currencyCode;

  /// Custom currency symbol. When null, the symbol is resolved from
  /// [currencyCode] or the locale.
  final String? symbol;

  /// Number of digits after the decimal separator.
  final int decimalDigits;

  /// Whether to include the currency symbol in the formatted output.
  final bool useSymbol;

  /// Whether to prefix positive amounts with `+`.
  final bool showPlusSign;

  /// Whether to use thousands grouping separators.
  final bool groupingEnabled;

  /// Whether the symbol appears before the amount.
  final bool symbolOnLeft;

  /// Whether to insert a space between the symbol and the amount.
  final bool spaceBetweenSymbolAndAmount;

  /// Returns a copy of this options object with the given fields replaced.
  CurrencyFormatOptions copyWith({
    String? locale,
    String? currencyCode,
    String? symbol,
    int? decimalDigits,
    bool? useSymbol,
    bool? showPlusSign,
    bool? groupingEnabled,
    bool? symbolOnLeft,
    bool? spaceBetweenSymbolAndAmount,
  }) {
    return CurrencyFormatOptions(
      locale: locale ?? this.locale,
      currencyCode: currencyCode ?? this.currencyCode,
      symbol: symbol ?? this.symbol,
      decimalDigits: decimalDigits ?? this.decimalDigits,
      useSymbol: useSymbol ?? this.useSymbol,
      showPlusSign: showPlusSign ?? this.showPlusSign,
      groupingEnabled: groupingEnabled ?? this.groupingEnabled,
      symbolOnLeft: symbolOnLeft ?? this.symbolOnLeft,
      spaceBetweenSymbolAndAmount:
          spaceBetweenSymbolAndAmount ?? this.spaceBetweenSymbolAndAmount,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is CurrencyFormatOptions &&
            runtimeType == other.runtimeType &&
            locale == other.locale &&
            currencyCode == other.currencyCode &&
            symbol == other.symbol &&
            decimalDigits == other.decimalDigits &&
            useSymbol == other.useSymbol &&
            showPlusSign == other.showPlusSign &&
            groupingEnabled == other.groupingEnabled &&
            symbolOnLeft == other.symbolOnLeft &&
            spaceBetweenSymbolAndAmount == other.spaceBetweenSymbolAndAmount;
  }

  @override
  int get hashCode => Object.hash(
        locale,
        currencyCode,
        symbol,
        decimalDigits,
        useSymbol,
        showPlusSign,
        groupingEnabled,
        symbolOnLeft,
        spaceBetweenSymbolAndAmount,
      );
}
