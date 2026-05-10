import 'package:intl/intl.dart';

class DateFormatter {
  DateFormatter._();

  static final _short = DateFormat('dd MMM, HH:mm');
  static final _month = DateFormat('MMMM yyyy');

  static String short(DateTime value) => _short.format(value);

  static String month(DateTime value) => _month.format(value);
}
