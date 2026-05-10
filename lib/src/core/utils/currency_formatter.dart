import 'package:intl/intl.dart';

class CurrencyFormatter {
  CurrencyFormatter._();

  static final _compact = NumberFormat.compactCurrency(symbol: 'TZS ');
  static final _standard =
      NumberFormat.currency(symbol: 'TZS ', decimalDigits: 0);

  static String format(num value) => _standard.format(value);

  static String compact(num value) => _compact.format(value);
}
