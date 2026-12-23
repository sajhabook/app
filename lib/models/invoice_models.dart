import '../config/enums.dart';

class InvoiceLineItem {
  const InvoiceLineItem({
    required this.name,
    required this.quantity,
    required this.unitPrice,
    required this.total,
  });

  final String name;
  final int quantity;
  final double unitPrice;
  final double total;

  factory InvoiceLineItem.fromJson(Map<String, dynamic> json) {
    return InvoiceLineItem(
      name: (json['name'] ?? json['serviceName'] ?? '').toString(),
      quantity: (json['quantity'] as num?)?.toInt() ?? 1,
      unitPrice: (json['unitPrice'] as num?)?.toDouble() ?? 0,
      total: (json['total'] as num?)?.toDouble() ?? 0,
    );
  }
}

class Invoice {
  const Invoice({
    required this.id,
    required this.invoiceNumber,
    required this.customerName,
    required this.totalAmount,
    required this.paidAmount,
    required this.status,
    this.items = const <InvoiceLineItem>[],
    this.createdAt = '',
  });

  final String id;
  final String invoiceNumber;
  final String customerName;
  final double totalAmount;
  final double paidAmount;
  final InvoiceStatus status;
  final List<InvoiceLineItem> items;
  final String createdAt;

  double get balanceDue =>
      (totalAmount - paidAmount).clamp(0, double.infinity);

  factory Invoice.fromJson(Map<String, dynamic> json) {
    final rawItems = json['items'];
    final items = rawItems is List
        ? rawItems
            .whereType<Map>()
            .map((e) => InvoiceLineItem.fromJson(Map<String, dynamic>.from(e)))
            .toList()
        : const <InvoiceLineItem>[];
    return Invoice(
      id: (json['id'] ?? '').toString(),
      invoiceNumber: (json['invoiceNumber'] ?? json['id'] ?? '').toString(),
      customerName: (json['customerName'] ?? '').toString(),
      totalAmount: (json['totalAmount'] as num?)?.toDouble() ?? 0,
      paidAmount: (json['paidAmount'] as num?)?.toDouble() ?? 0,
      status: InvoiceStatus.fromString(json['status']?.toString()),
      items: items,
      createdAt: (json['createdAt'] ?? '').toString(),
    );
  }
}

class PaymentRecord {
  const PaymentRecord({
    required this.id,
    required this.invoiceId,
    required this.amount,
    required this.method,
    this.createdAt = '',
  });

  final String id;
  final String invoiceId;
  final double amount;
  final PaymentMethod method;
  final String createdAt;

  factory PaymentRecord.fromJson(Map<String, dynamic> json) {
    return PaymentRecord(
      id: (json['id'] ?? '').toString(),
      invoiceId: (json['invoiceId'] ?? '').toString(),
      amount: (json['amount'] as num?)?.toDouble() ?? 0,
      method: PaymentMethod.fromString(json['method']?.toString()),
      createdAt: (json['createdAt'] ?? '').toString(),
    );
  }
}
