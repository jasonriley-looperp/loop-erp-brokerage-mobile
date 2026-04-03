enum QuoteStatus { draft, sent, accepted, rejected, expired }

extension QuoteStatusLabel on QuoteStatus {
  String get label {
    switch (this) {
      case QuoteStatus.draft:
        return 'Draft';
      case QuoteStatus.sent:
        return 'Sent';
      case QuoteStatus.accepted:
        return 'Accepted';
      case QuoteStatus.rejected:
        return 'Rejected';
      case QuoteStatus.expired:
        return 'Expired';
    }
  }
}

class Quote {
  final String id;
  final String name;
  final QuoteStatus status;
  final String? brokerageId;
  final String? customer;
  final String? material;
  final double? quantity;
  final String? uom;
  final double? unitPrice;
  final double? totalAmount;
  final String? currency;
  final DateTime? quoteDate;
  final DateTime? expiryDate;
  final String? notes;

  Quote({
    required this.id,
    required this.name,
    required this.status,
    this.brokerageId,
    this.customer,
    this.material,
    this.quantity,
    this.uom,
    this.unitPrice,
    this.totalAmount,
    this.currency,
    this.quoteDate,
    this.expiryDate,
    this.notes,
  });
}
