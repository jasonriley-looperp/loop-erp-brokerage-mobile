enum TransactionType { sale, purchase }

enum TransactionStatus { pending, confirmed, invoiced, paid, cancelled }

extension TransactionStatusLabel on TransactionStatus {
  String get label {
    switch (this) {
      case TransactionStatus.pending:
        return 'Pending';
      case TransactionStatus.confirmed:
        return 'Confirmed';
      case TransactionStatus.invoiced:
        return 'Invoiced';
      case TransactionStatus.paid:
        return 'Paid';
      case TransactionStatus.cancelled:
        return 'Cancelled';
    }
  }
}

class BrokerageTransaction {
  final String id;
  final String name;
  final TransactionType type;
  final TransactionStatus status;
  final String? brokerageId;
  final String? counterparty; // customer (sale) or vendor (purchase)
  final String? material;
  final double? quantity;
  final String? uom;
  final double? unitPrice;
  final double? totalAmount;
  final String? currency;
  final DateTime? transactionDate;
  final String? invoiceNo;
  final String? notes;

  BrokerageTransaction({
    required this.id,
    required this.name,
    required this.type,
    required this.status,
    this.brokerageId,
    this.counterparty,
    this.material,
    this.quantity,
    this.uom,
    this.unitPrice,
    this.totalAmount,
    this.currency,
    this.transactionDate,
    this.invoiceNo,
    this.notes,
  });
}
