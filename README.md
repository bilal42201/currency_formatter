# currency_formatter

A lightweight Flutter package for formatting, parsing, and compact-display of currency values with locale and symbol support.

## Features

- **Locale-aware formatting** — Uses `intl` for standard currency patterns (`en_US`, `de_DE`, `fr_FR`, etc.)
- **Compact notation** — Display large amounts as `$1.2K`, `€3.5M`, `£1.1B`
- **Parse formatted strings** — Convert `"$1,234.56"` back to `1234.56`
- **Customizable options** — Symbol, decimal digits, grouping, plus sign, symbol placement
- **40+ currency symbols** — Built-in ISO 4217 symbol map (USD, EUR, GBP, INR, PKR, and more)

## Installation

Add to your `pubspec.yaml`:

```yaml
dependencies:
  greelogix_currency_formatter:
    path: ../currency_formatter   # local path
    # or from pub.dev when published:
    # greelogix_currency_formatter: ^1.0.0
```

Then run:

```bash
flutter pub get
```

## Usage

### Basic formatting

```dart
import 'package:greelogix_currency_formatter/greelogix_currency_formatter.dart';

void main() {
  print(CurrencyFormatter.format(1234.56));
  // => $1,234.56

  print(CurrencyFormatter.format(99.9, options: CurrencyFormatOptions(
    currencyCode: 'EUR',
    locale: 'de_DE',
  )));
  // => 99,90 €
}
```

### Compact notation

```dart
print(CurrencyFormatter.formatCompact(1500000));
// => $1.5M

print(CurrencyFormatter.formatCompact(3500, options: CurrencyFormatOptions(
  currencyCode: 'GBP',
  symbol: '£',
)));
// => £3.5K
```

### Parse formatted strings

```dart
final amount = CurrencyFormatter.parse(r'$1,234.56');
// Compact output is rounded. Parsing recovers the displayed amount.
final compact = CurrencyFormatter.parse(r'$1.2M'); // 1200000
print(amount); // => 1234.56
```

### Custom options

```dart
const options = CurrencyFormatOptions(
  locale: 'en_US',
  currencyCode: 'USD',
  decimalDigits: 0,
  showPlusSign: true,
  symbolOnLeft: true,
  spaceBetweenSymbolAndAmount: false,
);

print(CurrencyFormatter.format(500, options: options));
// => +$500
```

## Example

See the [`example/`](example/) directory for a full Flutter demo app.

```bash
cd example
flutter run
```

## API Reference

| Class / Method | Description |
|---|---|
| `CurrencyFormatter.format()` | Format a number as currency |
| `CurrencyFormatter.formatCompact()` | Format with K/M/B/T suffixes |
| `CurrencyFormatter.parse()` | Parse a formatted string to `double` |
| `CurrencyFormatter.symbolFor()` | Look up symbol for a currency code |
| `CurrencyFormatOptions` | Configuration for formatting behavior |
| `CurrencySymbols` | ISO 4217 symbol lookup table |

## License

MIT — see [LICENSE](LICENSE) for details.
