import 'package:greelogix_currency_formatter/greelogix_currency_formatter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CurrencyFormatter.format', () {
    test('disabling grouping keeps three fractional digits intact', () {
      const options = CurrencyFormatOptions(
        groupingEnabled: false,
        decimalDigits: 3,
      );
      expect(CurrencyFormatter.format(1234.567, options: options), r'$1234.567');
      expect(
        CurrencyFormatter.format(
          1234.567,
          options: options.copyWith(locale: 'de_DE', symbol: 'EUR'),
        ),
        'EUR1234,567',
      );
      expect(
        CurrencyFormatter.format(
          1234.567,
          options: options.copyWith(locale: 'fr_FR'),
        ),
        contains('1234,567'),
      );
    });

    test('formats USD with default options', () {
      expect(CurrencyFormatter.format(1234.56), r'$1,234.56');
    });

    test('formats zero', () {
      expect(CurrencyFormatter.format(0), r'$0.00');
    });

    test('formats negative amounts', () {
      expect(CurrencyFormatter.format(-99.5), r'-$99.50');
    });

    test('formats EUR with German locale', () {
      final formatted = CurrencyFormatter.format(
        1234.56,
        options: const CurrencyFormatOptions(
          locale: 'de_DE',
          currencyCode: 'EUR',
        ),
      );
      expect(formatted, contains('1.234,56'));
      expect(formatted, contains('€'));
    });

    test('formats without symbol', () {
      expect(
        CurrencyFormatter.format(
          42.5,
          options: const CurrencyFormatOptions(useSymbol: false),
        ),
        '42.50',
      );
    });

    test('shows plus sign for positive values when enabled', () {
      expect(
        CurrencyFormatter.format(
          10,
          options: const CurrencyFormatOptions(showPlusSign: true),
        ),
        r'+$10.00',
      );
    });

    test('formats with custom symbol on the right', () {
      expect(
        CurrencyFormatter.format(
          100,
          options: const CurrencyFormatOptions(
            symbol: 'PKR',
            symbolOnLeft: false,
            spaceBetweenSymbolAndAmount: true,
          ),
        ),
        '100.00 PKR',
      );
    });

    test('formats INR', () {
      expect(
        CurrencyFormatter.format(
          9999.99,
          options: const CurrencyFormatOptions(
            currencyCode: 'INR',
            locale: 'en_IN',
          ),
        ),
        contains('₹'),
      );
    });
  });

  group('CurrencyFormatter.formatCompact', () {
    test('zero fractional digits keep trailing integer zeros', () {
      expect(CurrencyFormatter.formatCompact(10000, fractionDigits: 0), r'$10K');
      expect(
        CurrencyFormatter.formatCompact(-100000000, fractionDigits: 0),
        r'-$100M',
      );
    });

    test('formats thousands', () {
      expect(
        CurrencyFormatter.formatCompact(1500),
        r'$1.5K',
      );
    });

    test('formats millions', () {
      expect(
        CurrencyFormatter.formatCompact(2500000),
        r'$2.5M',
      );
    });

    test('formats billions', () {
      expect(
        CurrencyFormatter.formatCompact(1200000000),
        r'$1.2B',
      );
    });

    test('formats values below 1000 without suffix', () {
      expect(
        CurrencyFormatter.formatCompact(999),
        r'$999.00',
      );
    });

    test('formats negative compact values', () {
      expect(
        CurrencyFormatter.formatCompact(-3500),
        r'-$3.5K',
      );
    });
  });

  group('CurrencyFormatter.parse', () {
    test('expands compact suffixes to the displayed amount', () {
      expect(CurrencyFormatter.parse(r'$1.2M'), 1200000);
      expect(CurrencyFormatter.parse(r'-$10K'), -10000);
      expect(CurrencyFormatter.parse('2.5B'), 2500000000);
      expect(CurrencyFormatter.parse('(3T)'), -3000000000000);
    });

    test('distinguishes a trailing currency symbol from a compact suffix', () {
      const options = CurrencyFormatOptions(
        currencyCode: 'MYR',
        symbolOnLeft: false,
      );
      expect(CurrencyFormatter.parse('12RM', options: options), 12);
      final value = CurrencyFormatter.formatCompact(2500000, options: options);
      expect(CurrencyFormatter.parse(value, options: options), 2500000);
    });

    test('parses USD formatted string', () {
      expect(
        CurrencyFormatter.parse(r'$1,234.56'),
        1234.56,
      );
    });

    test('parses negative values', () {
      expect(
        CurrencyFormatter.parse(r'-$50.25'),
        -50.25,
      );
    });

    test('parses values without symbol', () {
      expect(
        CurrencyFormatter.parse(
          '1,234.56',
          options: const CurrencyFormatOptions(useSymbol: false),
        ),
        1234.56,
      );
    });

    test('returns null for invalid input', () {
      expect(CurrencyFormatter.parse('not-a-number'), isNull);
      expect(CurrencyFormatter.parse(''), isNull);
    });
  });

  group('CurrencySymbols', () {
    test('returns known symbols', () {
      expect(CurrencySymbols.symbolFor('USD'), r'$');
      expect(CurrencySymbols.symbolFor('EUR'), '€');
      expect(CurrencySymbols.symbolFor('PKR'), '₨');
    });

    test('falls back to currency code when unknown', () {
      expect(CurrencySymbols.symbolFor('XYZ'), 'XYZ');
    });
  });

  group('CurrencyFormatOptions', () {
    test('copyWith replaces selected fields', () {
      const original = CurrencyFormatOptions();
      final updated = original.copyWith(
        locale: 'fr_FR',
        currencyCode: 'EUR',
        decimalDigits: 0,
      );

      expect(updated.locale, 'fr_FR');
      expect(updated.currencyCode, 'EUR');
      expect(updated.decimalDigits, 0);
      expect(updated.useSymbol, original.useSymbol);
    });
  });
}
