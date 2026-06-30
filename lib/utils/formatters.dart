import 'package:intl/intl.dart';

class CurrencyFormatter {
  static final _formatter = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 0,
  );

  static String format(double amount) {
    return _formatter.format(amount);
  }
}

class DateFormatter {
  static final _displayFormat = DateFormat('dd MMM yyyy');
  static final _shortFormat = DateFormat('dd MMM');

  static String display(DateTime date) => _displayFormat.format(date);
  static String short(DateTime date) => _shortFormat.format(date);
}
