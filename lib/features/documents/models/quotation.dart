/// نموذج عرض سعر — بيانات فقط، بدون قاعدة بيانات في هذه المرحلة.
class QuotationItem {
  const QuotationItem({
    required this.description,
    required this.quantity,
    required this.unitPrice,
  });

  final String description;
  final int quantity;
  final double unitPrice;

  double get total => quantity * unitPrice;
}

class Quotation {
  const Quotation({
    required this.number,
    required this.date,
    required this.customerName,
    required this.customerPhone,
    required this.items,
    this.discount = 0,
    this.validityDays = 15,
    this.notes,
    this.currency = 'د.ل',
  });

  final String number;
  final DateTime date;
  final String customerName;
  final String customerPhone;
  final List<QuotationItem> items;
  final double discount;
  final int validityDays;
  final String? notes;
  final String currency;

  double get subtotal =>
      items.fold(0, (sum, item) => sum + item.total);
  double get total => subtotal - discount;
}
