## 1.0.2

- Apply Dart formatting and document how parsing compact amounts handles rounding.

## 1.0.1

* Preserve fractional digits and locale-specific decimal separators when grouping is disabled.
* Expand K, M, B and T suffixes when parsing compact output.
* Preserve integer zeros when formatting compact amounts with zero fractional digits.

## 1.0.0

* Initial release of `greelogix_currency_formatter`.
* Added `CurrencyFormatter.format()` for locale-aware currency formatting.
* Added `CurrencyFormatter.formatCompact()` for compact notation (`$1.2K`, `€3.5M`).
* Added `CurrencyFormatter.parse()` to convert formatted strings back to numbers.
* Added `CurrencyFormatOptions` for locale, currency code, symbol, decimal digits, and layout control.
* Added `CurrencySymbols` with common ISO 4217 currency symbol mappings.
* Included example Flutter app demonstrating all formatting features.
