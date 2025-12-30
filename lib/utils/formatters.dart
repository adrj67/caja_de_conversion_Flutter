import 'package:intl/intl.dart';

final NumberFormat monedaAR = NumberFormat.currency(
  locale: 'es_AR',
  symbol: '\$',
  decimalDigits: 2,
  customPattern: '¤ #,##0.00',
);