import 'package:intl/intl.dart';

// ignore_for_file: deprecated_member_use

class DateFormatter {
  DateFormatter._();

  static final _short = DateFormat('dd MMM, HH:mm');
  static final _day = DateFormat('dd MMM');
  static final _month = DateFormat('MMMM yyyy');

  static String short(DateTime value) => _short.format(value);

  static String day(DateTime value) => _day.format(value);

  static String month(DateTime value) => _month.format(value);
}
