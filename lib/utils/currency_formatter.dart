import 'package:intl/intl.dart';

String formatCurrency(dynamic amount) {
  // Formatage en francs guinéens (GNF)
  final formatter = NumberFormat.currency(
    locale: 'fr_GN',
    symbol: '',
    decimalDigits: 0,
  );
  
  double amountValue = 0;
  
  if (amount is int) {
    amountValue = amount.toDouble();
  } else if (amount is double) {
    amountValue = amount;
  } else if (amount is String) {
    amountValue = double.tryParse(amount) ?? 0;
  }
  
  return '${formatter.format(amountValue)} GNF';
}
