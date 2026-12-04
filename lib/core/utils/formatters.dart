import 'package:intl/intl.dart';

String formatRupees(int amount) {
  return NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 0,
  ).format(amount);
}
