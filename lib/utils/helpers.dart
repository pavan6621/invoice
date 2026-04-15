import 'package:intl/intl.dart';

class Helpers {
  static String formatCurrency(double value) {
    return NumberFormat.currency(symbol: '₹').format(value);
  }
}