import 'package:intl/intl.dart';

extension AmountFormatting on String {
  String toAmount() {
    if (isEmpty) return "0.00";

    final number = double.tryParse(replaceAll(',', ''));
    if (number == null) return this;

    final formatter = NumberFormat("#,##0.00", "en_US");
    return formatter.format(number);
  }
}
