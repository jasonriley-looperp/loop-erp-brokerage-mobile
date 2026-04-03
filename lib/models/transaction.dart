import 'package:uuid/uuid.dart';

enum TransactionType { sale, purchase }

// NS-aligned document subtypes
enum NsTransactionType {
  salesOrder,
  purchaseOrder,
  salesContract,
  purchaseContract,
  itemReceipt,
  bill,
  itemShipment,
  invoice,
  vendorBill,
  creditMemo,
  other,
}

extension NsTransactionTypeLabel on NsTransactionType {
  String get label {
    switch (this) {
      case NsTransactionType.salesOrder:
        return 'Sales Order';
      case NsTransactionType.purchaseOrder:
        return 'Purchase Order';
      case NsTransactionType.salesContract:
        return 'Sales Contract';
      case NsTransactionType.purchaseContract:
        return 'Purchase Contract';
      case NsTransactionType.itemReceipt:
        return 'Item Receipt';
      case NsTransactionType.bill:
        return 'Bill';
      case NsTransactionType.itemShipment:
        return 'Item Shipment';
      case NsTransactionType.invoice:
        return 'Invoice';
      case NsTransactionType.vendorBill:
        return 'Vendor Bill';
      case NsTransactionType.creditMemo:
        return 'Credit Memo';
      case NsTransactionType.other:
        return 'Other';
    }
  }

  TransactionType get transactionType {
    switch (this) {
      case NsTransactionType.salesOrder:
      case NsTransactionType.salesContract:
      case NsTransactionType.itemShipment:
      case NsTransactionType.invoice:
        return TransactionType.sale;
      case NsTransactionType.purchaseOrder:
      case NsTransactionType.purchaseContract:
      case NsTransactionType.itemReceipt:
      case NsTransactionType.bill:
      case NsTransactionType.vendorBill:
        return TransactionType.purchase;
      default:
        return TransactionType.sale;
    }
  }
}

enum TransactionStatus { pending, confirmed, partiallyFulfilled, invoiced, paid, cancelled }

extension TransactionStatusLabel on TransactionStatus {
  String get label {
    switch (this) {
      case TransactionStatus.pending:
        return 'Pending';
      case TransactionStatus.confirmed:
        return 'Confirmed';
      case TransactionStatus.partiallyFulfilled:
        return 'Partially Fulfilled';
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
  final NsTransactionType nsType;
  final TransactionStatus status;
  final String? brokerageId;
  final String? counterparty;
  final String? material;
  final double? quantity;
  final String? uom;
  final double? unitPrice;
  final double? totalAmount;
  final String? currency;
  final DateTime? transactionDate;
  final String? documentNumber;
  final String? invoiceNo;
  final String? memo;
  final bool isFreight;
  final String? notes;
  final DateTime? createdAt;

  BrokerageTransaction({
    String? id,
    required this.name,
    required this.type,
    this.nsType = NsTransactionType.other,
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
    this.documentNumber,
    this.invoiceNo,
    this.memo,
    this.isFreight = false,
    this.notes,
    DateTime? createdAt,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now();

  BrokerageTransaction copyWith({
    String? name,
    TransactionType? type,
    NsTransactionType? nsType,
    TransactionStatus? status,
    String? brokerageId,
    String? counterparty,
    String? material,
    double? quantity,
    String? uom,
    double? unitPrice,
    double? totalAmount,
    String? currency,
    DateTime? transactionDate,
    String? documentNumber,
    String? invoiceNo,
    String? memo,
    bool? isFreight,
    String? notes,
  }) {
    return BrokerageTransaction(
      id: id,
      name: name ?? this.name,
      type: type ?? this.type,
      nsType: nsType ?? this.nsType,
      status: status ?? this.status,
      brokerageId: brokerageId ?? this.brokerageId,
      counterparty: counterparty ?? this.counterparty,
      material: material ?? this.material,
      quantity: quantity ?? this.quantity,
      uom: uom ?? this.uom,
      unitPrice: unitPrice ?? this.unitPrice,
      totalAmount: totalAmount ?? this.totalAmount,
      currency: currency ?? this.currency,
      transactionDate: transactionDate ?? this.transactionDate,
      documentNumber: documentNumber ?? this.documentNumber,
      invoiceNo: invoiceNo ?? this.invoiceNo,
      memo: memo ?? this.memo,
      isFreight: isFreight ?? this.isFreight,
      notes: notes ?? this.notes,
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'type': type.name,
      'ns_type': nsType.name,
      'status': status.name,
      'brokerage_id': brokerageId,
      'counterparty': counterparty,
      'material': material,
      'quantity': quantity,
      'uom': uom,
      'unit_price': unitPrice,
      'total_amount': totalAmount,
      'currency': currency,
      'transaction_date': transactionDate?.toIso8601String(),
      'document_number': documentNumber,
      'invoice_no': invoiceNo,
      'memo': memo,
      'is_freight': isFreight ? 1 : 0,
      'notes': notes,
      'created_at': createdAt?.toIso8601String(),
    };
  }

  factory BrokerageTransaction.fromMap(Map<String, dynamic> map) {
    return BrokerageTransaction(
      id: map['id'] as String,
      name: map['name'] as String,
      type: TransactionType.values.firstWhere(
        (e) => e.name == map['type'],
        orElse: () => TransactionType.sale,
      ),
      nsType: NsTransactionType.values.firstWhere(
        (e) => e.name == map['ns_type'],
        orElse: () => NsTransactionType.other,
      ),
      status: TransactionStatus.values.firstWhere(
        (e) => e.name == map['status'],
        orElse: () => TransactionStatus.pending,
      ),
      brokerageId: map['brokerage_id'] as String?,
      counterparty: map['counterparty'] as String?,
      material: map['material'] as String?,
      quantity: (map['quantity'] as num?)?.toDouble(),
      uom: map['uom'] as String?,
      unitPrice: (map['unit_price'] as num?)?.toDouble(),
      totalAmount: (map['total_amount'] as num?)?.toDouble(),
      currency: map['currency'] as String?,
      transactionDate: map['transaction_date'] != null
          ? DateTime.parse(map['transaction_date'] as String)
          : null,
      documentNumber: map['document_number'] as String?,
      invoiceNo: map['invoice_no'] as String?,
      memo: map['memo'] as String?,
      isFreight: map['is_freight'] == 1,
      notes: map['notes'] as String?,
      createdAt: map['created_at'] != null
          ? DateTime.parse(map['created_at'] as String)
          : null,
    );
  }
}
