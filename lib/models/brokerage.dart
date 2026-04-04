import 'package:uuid/uuid.dart';

enum BrokerageType {
  supplierSourced,
  customerSourced,
  dropShip,
  brokerBuy,
  brokerSell,
}

enum BrokerageStatus {
  open,
  inProgress,
  complete,
  cancelled,
  onHold,
}

extension BrokerageTypeLabel on BrokerageType {
  String get label {
    switch (this) {
      case BrokerageType.supplierSourced:
        return 'Supplier-sourced';
      case BrokerageType.customerSourced:
        return 'Customer-sourced';
      case BrokerageType.dropShip:
        return 'Drop Ship';
      case BrokerageType.brokerBuy:
        return 'Broker Buy';
      case BrokerageType.brokerSell:
        return 'Broker Sell';
    }
  }
}

extension BrokerageStatusLabel on BrokerageStatus {
  String get label {
    switch (this) {
      case BrokerageStatus.open:
        return 'Open';
      case BrokerageStatus.inProgress:
        return 'In Progress';
      case BrokerageStatus.complete:
        return 'Complete';
      case BrokerageStatus.cancelled:
        return 'Cancelled';
      case BrokerageStatus.onHold:
        return 'On Hold';
    }
  }
}

class Brokerage {
  final String id;
  final String name;
  final BrokerageType type;
  final BrokerageStatus status;

  // Primary Info
  final String? customer;
  final String? consignee;
  final String? subsidiary;
  final String? salesContractNo;
  final String? salesOrderNo;
  final String? customerReferenceNo;
  final String? exportLicenseNo;
  final bool domesticBrokerage;
  final bool exportBrokerage;
  final bool finalDeliveryConfirmation;
  final bool customerApproval;
  final bool lcRequired;
  final String? lcNumber;
  final String? customsBroker;
  final String? customsContactInfo;
  final String? brokerageNotes;

  // Important Dates
  final DateTime? brokerageTicketDate;
  final DateTime? confirmationDate;
  final DateTime? erd;
  final DateTime? cutoffDate;
  final DateTime? departureDate;
  final DateTime? arrivalDate;
  final DateTime? expectedDeliveryDate;
  final DateTime? containerDelivery;
  final DateTime? documentationDeadline;

  // Classification
  final String? location;
  final String? brokerageManager;
  final String? agent;

  // Booking & Logistics
  final String? exporterShipper;
  final String? shipmentPriorityLevel;
  final String? pickupTerminal;
  final String? portOfDelivery;
  final String? modeOfTransportation; // legacy single value
  final List<String> modesOfTransportation; // multi-modal support
  final String? shippingLine;
  final String? deliveryTerminal;
  final String? destinationCountry;
  final String? vesselName;
  final String? voyageNumber;
  final String? bookingLogisticsNotes;
  final double? totalBrokerageFreight;

  // Terms & Conditions
  final String? incoterms;
  final String? paymentTerms;
  final String? primaryCurrency;
  final double? exchangeRate;
  final String? invoiceGroup;
  final bool deliveryInspectionRequired;

  // Materials
  final double? maxContainerWeight;
  final double? avgContainerWeight;
  final String? goods;
  final String? sourcedFrom;
  final String? salesUom;
  final int? approxContainers;
  final String? hsScheduleBCodes;

  // Booking
  final String? bookingId;

  // Documentation
  final bool certificateOfOrigin;
  final String? documentationStatus;

  // P&L — Estimated (from linked contracts/orders)
  final double? salesEstimated;
  final double? purchasesEstimated;
  final double? freightEstimated;

  // P&L — Actual (from invoices/bills)
  final double? revenueActual;
  final double? cogsActual;
  final double? freightBillsActual;
  final double? freightInvoicesActual;

  // Audit
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Brokerage({
    String? id,
    required this.name,
    required this.type,
    required this.status,
    this.customer,
    this.consignee,
    this.subsidiary,
    this.salesContractNo,
    this.salesOrderNo,
    this.customerReferenceNo,
    this.exportLicenseNo,
    this.domesticBrokerage = false,
    this.exportBrokerage = false,
    this.finalDeliveryConfirmation = false,
    this.customerApproval = false,
    this.lcRequired = false,
    this.lcNumber,
    this.customsBroker,
    this.customsContactInfo,
    this.brokerageNotes,
    this.brokerageTicketDate,
    this.confirmationDate,
    this.erd,
    this.cutoffDate,
    this.departureDate,
    this.arrivalDate,
    this.expectedDeliveryDate,
    this.containerDelivery,
    this.documentationDeadline,
    this.location,
    this.brokerageManager,
    this.agent,
    this.exporterShipper,
    this.shipmentPriorityLevel,
    this.pickupTerminal,
    this.portOfDelivery,
    this.modeOfTransportation,
    this.modesOfTransportation = const [],
    this.shippingLine,
    this.deliveryTerminal,
    this.destinationCountry,
    this.vesselName,
    this.voyageNumber,
    this.bookingLogisticsNotes,
    this.totalBrokerageFreight,
    this.incoterms,
    this.paymentTerms,
    this.primaryCurrency,
    this.exchangeRate,
    this.invoiceGroup,
    this.deliveryInspectionRequired = false,
    this.maxContainerWeight,
    this.avgContainerWeight,
    this.goods,
    this.sourcedFrom,
    this.salesUom,
    this.approxContainers,
    this.hsScheduleBCodes,
    this.bookingId,
    this.certificateOfOrigin = false,
    this.documentationStatus,
    this.salesEstimated,
    this.purchasesEstimated,
    this.freightEstimated,
    this.revenueActual,
    this.cogsActual,
    this.freightBillsActual,
    this.freightInvoicesActual,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  // Computed P&L getters
  double get marginEstimated {
    final s = salesEstimated ?? 0;
    final p = purchasesEstimated ?? 0;
    final f = freightEstimated ?? totalBrokerageFreight ?? 0;
    return s - p - f;
  }

  double get marginPctEstimated {
    final s = salesEstimated ?? 0;
    if (s == 0) return 0;
    return (marginEstimated / s) * 100;
  }

  double get marginActual {
    final r = revenueActual ?? 0;
    final c = cogsActual ?? 0;
    final fb = freightBillsActual ?? 0;
    final fi = freightInvoicesActual ?? 0;
    return r - c - fb - fi;
  }

  double get marginPctActual {
    final r = revenueActual ?? 0;
    if (r == 0) return 0;
    return (marginActual / r) * 100;
  }

  Brokerage copyWith({
    String? name,
    BrokerageType? type,
    BrokerageStatus? status,
    String? customer,
    String? consignee,
    String? subsidiary,
    String? salesContractNo,
    String? salesOrderNo,
    String? customerReferenceNo,
    String? exportLicenseNo,
    bool? domesticBrokerage,
    bool? exportBrokerage,
    bool? finalDeliveryConfirmation,
    bool? customerApproval,
    bool? lcRequired,
    String? lcNumber,
    String? customsBroker,
    String? customsContactInfo,
    String? brokerageNotes,
    DateTime? brokerageTicketDate,
    DateTime? confirmationDate,
    DateTime? erd,
    DateTime? cutoffDate,
    DateTime? departureDate,
    DateTime? arrivalDate,
    DateTime? expectedDeliveryDate,
    DateTime? containerDelivery,
    DateTime? documentationDeadline,
    String? location,
    String? brokerageManager,
    String? agent,
    String? exporterShipper,
    String? shipmentPriorityLevel,
    String? pickupTerminal,
    String? portOfDelivery,
    String? modeOfTransportation,
    List<String>? modesOfTransportation,
    String? shippingLine,
    String? deliveryTerminal,
    String? destinationCountry,
    String? vesselName,
    String? voyageNumber,
    String? bookingLogisticsNotes,
    double? totalBrokerageFreight,
    String? incoterms,
    String? paymentTerms,
    String? primaryCurrency,
    double? exchangeRate,
    String? invoiceGroup,
    bool? deliveryInspectionRequired,
    double? maxContainerWeight,
    double? avgContainerWeight,
    String? goods,
    String? sourcedFrom,
    String? salesUom,
    int? approxContainers,
    String? hsScheduleBCodes,
    String? bookingId,
    bool? certificateOfOrigin,
    String? documentationStatus,
    double? salesEstimated,
    double? purchasesEstimated,
    double? freightEstimated,
    double? revenueActual,
    double? cogsActual,
    double? freightBillsActual,
    double? freightInvoicesActual,
  }) {
    return Brokerage(
      id: id,
      name: name ?? this.name,
      type: type ?? this.type,
      status: status ?? this.status,
      customer: customer ?? this.customer,
      consignee: consignee ?? this.consignee,
      subsidiary: subsidiary ?? this.subsidiary,
      salesContractNo: salesContractNo ?? this.salesContractNo,
      salesOrderNo: salesOrderNo ?? this.salesOrderNo,
      customerReferenceNo: customerReferenceNo ?? this.customerReferenceNo,
      exportLicenseNo: exportLicenseNo ?? this.exportLicenseNo,
      domesticBrokerage: domesticBrokerage ?? this.domesticBrokerage,
      exportBrokerage: exportBrokerage ?? this.exportBrokerage,
      finalDeliveryConfirmation: finalDeliveryConfirmation ?? this.finalDeliveryConfirmation,
      customerApproval: customerApproval ?? this.customerApproval,
      lcRequired: lcRequired ?? this.lcRequired,
      lcNumber: lcNumber ?? this.lcNumber,
      customsBroker: customsBroker ?? this.customsBroker,
      customsContactInfo: customsContactInfo ?? this.customsContactInfo,
      brokerageNotes: brokerageNotes ?? this.brokerageNotes,
      brokerageTicketDate: brokerageTicketDate ?? this.brokerageTicketDate,
      confirmationDate: confirmationDate ?? this.confirmationDate,
      erd: erd ?? this.erd,
      cutoffDate: cutoffDate ?? this.cutoffDate,
      departureDate: departureDate ?? this.departureDate,
      arrivalDate: arrivalDate ?? this.arrivalDate,
      expectedDeliveryDate: expectedDeliveryDate ?? this.expectedDeliveryDate,
      containerDelivery: containerDelivery ?? this.containerDelivery,
      documentationDeadline: documentationDeadline ?? this.documentationDeadline,
      location: location ?? this.location,
      brokerageManager: brokerageManager ?? this.brokerageManager,
      agent: agent ?? this.agent,
      exporterShipper: exporterShipper ?? this.exporterShipper,
      shipmentPriorityLevel: shipmentPriorityLevel ?? this.shipmentPriorityLevel,
      pickupTerminal: pickupTerminal ?? this.pickupTerminal,
      portOfDelivery: portOfDelivery ?? this.portOfDelivery,
      modeOfTransportation: modeOfTransportation ?? this.modeOfTransportation,
      modesOfTransportation: modesOfTransportation ?? this.modesOfTransportation,
      shippingLine: shippingLine ?? this.shippingLine,
      deliveryTerminal: deliveryTerminal ?? this.deliveryTerminal,
      destinationCountry: destinationCountry ?? this.destinationCountry,
      vesselName: vesselName ?? this.vesselName,
      voyageNumber: voyageNumber ?? this.voyageNumber,
      bookingLogisticsNotes: bookingLogisticsNotes ?? this.bookingLogisticsNotes,
      totalBrokerageFreight: totalBrokerageFreight ?? this.totalBrokerageFreight,
      incoterms: incoterms ?? this.incoterms,
      paymentTerms: paymentTerms ?? this.paymentTerms,
      primaryCurrency: primaryCurrency ?? this.primaryCurrency,
      exchangeRate: exchangeRate ?? this.exchangeRate,
      invoiceGroup: invoiceGroup ?? this.invoiceGroup,
      deliveryInspectionRequired: deliveryInspectionRequired ?? this.deliveryInspectionRequired,
      maxContainerWeight: maxContainerWeight ?? this.maxContainerWeight,
      avgContainerWeight: avgContainerWeight ?? this.avgContainerWeight,
      goods: goods ?? this.goods,
      sourcedFrom: sourcedFrom ?? this.sourcedFrom,
      salesUom: salesUom ?? this.salesUom,
      approxContainers: approxContainers ?? this.approxContainers,
      hsScheduleBCodes: hsScheduleBCodes ?? this.hsScheduleBCodes,
      bookingId: bookingId ?? this.bookingId,
      certificateOfOrigin: certificateOfOrigin ?? this.certificateOfOrigin,
      documentationStatus: documentationStatus ?? this.documentationStatus,
      salesEstimated: salesEstimated ?? this.salesEstimated,
      purchasesEstimated: purchasesEstimated ?? this.purchasesEstimated,
      freightEstimated: freightEstimated ?? this.freightEstimated,
      revenueActual: revenueActual ?? this.revenueActual,
      cogsActual: cogsActual ?? this.cogsActual,
      freightBillsActual: freightBillsActual ?? this.freightBillsActual,
      freightInvoicesActual: freightInvoicesActual ?? this.freightInvoicesActual,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'type': type.name,
      'status': status.name,
      'customer': customer,
      'consignee': consignee,
      'subsidiary': subsidiary,
      'sales_contract_no': salesContractNo,
      'sales_order_no': salesOrderNo,
      'customer_reference_no': customerReferenceNo,
      'export_license_no': exportLicenseNo,
      'domestic_brokerage': domesticBrokerage ? 1 : 0,
      'export_brokerage': exportBrokerage ? 1 : 0,
      'final_delivery_confirmation': finalDeliveryConfirmation ? 1 : 0,
      'customer_approval': customerApproval ? 1 : 0,
      'lc_required': lcRequired ? 1 : 0,
      'lc_number': lcNumber,
      'customs_broker': customsBroker,
      'customs_contact_info': customsContactInfo,
      'brokerage_notes': brokerageNotes,
      'brokerage_ticket_date': brokerageTicketDate?.toIso8601String(),
      'confirmation_date': confirmationDate?.toIso8601String(),
      'erd': erd?.toIso8601String(),
      'cutoff_date': cutoffDate?.toIso8601String(),
      'departure_date': departureDate?.toIso8601String(),
      'arrival_date': arrivalDate?.toIso8601String(),
      'expected_delivery_date': expectedDeliveryDate?.toIso8601String(),
      'container_delivery': containerDelivery?.toIso8601String(),
      'documentation_deadline': documentationDeadline?.toIso8601String(),
      'location': location,
      'brokerage_manager': brokerageManager,
      'agent': agent,
      'exporter_shipper': exporterShipper,
      'shipment_priority_level': shipmentPriorityLevel,
      'pickup_terminal': pickupTerminal,
      'port_of_delivery': portOfDelivery,
      'mode_of_transportation': modeOfTransportation,
      'modes_of_transportation': modesOfTransportation.join(','),
      'shipping_line': shippingLine,
      'delivery_terminal': deliveryTerminal,
      'destination_country': destinationCountry,
      'vessel_name': vesselName,
      'voyage_number': voyageNumber,
      'booking_logistics_notes': bookingLogisticsNotes,
      'total_brokerage_freight': totalBrokerageFreight,
      'incoterms': incoterms,
      'payment_terms': paymentTerms,
      'primary_currency': primaryCurrency,
      'exchange_rate': exchangeRate,
      'invoice_group': invoiceGroup,
      'delivery_inspection_required': deliveryInspectionRequired ? 1 : 0,
      'max_container_weight': maxContainerWeight,
      'avg_container_weight': avgContainerWeight,
      'goods': goods,
      'sourced_from': sourcedFrom,
      'sales_uom': salesUom,
      'approx_containers': approxContainers,
      'hs_schedule_b_codes': hsScheduleBCodes,
      'booking_id': bookingId,
      'certificate_of_origin': certificateOfOrigin ? 1 : 0,
      'documentation_status': documentationStatus,
      'sales_estimated': salesEstimated,
      'purchases_estimated': purchasesEstimated,
      'freight_estimated': freightEstimated,
      'revenue_actual': revenueActual,
      'cogs_actual': cogsActual,
      'freight_bills_actual': freightBillsActual,
      'freight_invoices_actual': freightInvoicesActual,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  factory Brokerage.fromMap(Map<String, dynamic> map) {
    final modesStr = map['modes_of_transportation'] as String?;
    final modes = (modesStr != null && modesStr.isNotEmpty)
        ? modesStr.split(',').where((s) => s.isNotEmpty).toList()
        : <String>[];
    return Brokerage(
      id: map['id'] as String,
      name: map['name'] as String,
      type: BrokerageType.values.firstWhere(
        (e) => e.name == map['type'],
        orElse: () => BrokerageType.dropShip,
      ),
      status: BrokerageStatus.values.firstWhere(
        (e) => e.name == map['status'],
        orElse: () => BrokerageStatus.open,
      ),
      customer: map['customer'] as String?,
      consignee: map['consignee'] as String?,
      subsidiary: map['subsidiary'] as String?,
      salesContractNo: map['sales_contract_no'] as String?,
      salesOrderNo: map['sales_order_no'] as String?,
      customerReferenceNo: map['customer_reference_no'] as String?,
      exportLicenseNo: map['export_license_no'] as String?,
      domesticBrokerage: map['domestic_brokerage'] == 1,
      exportBrokerage: map['export_brokerage'] == 1,
      finalDeliveryConfirmation: map['final_delivery_confirmation'] == 1,
      customerApproval: map['customer_approval'] == 1,
      lcRequired: map['lc_required'] == 1,
      lcNumber: map['lc_number'] as String?,
      customsBroker: map['customs_broker'] as String?,
      customsContactInfo: map['customs_contact_info'] as String?,
      brokerageNotes: map['brokerage_notes'] as String?,
      brokerageTicketDate: map['brokerage_ticket_date'] != null
          ? DateTime.parse(map['brokerage_ticket_date'] as String)
          : null,
      confirmationDate: map['confirmation_date'] != null
          ? DateTime.parse(map['confirmation_date'] as String)
          : null,
      erd: map['erd'] != null ? DateTime.parse(map['erd'] as String) : null,
      cutoffDate: map['cutoff_date'] != null
          ? DateTime.parse(map['cutoff_date'] as String)
          : null,
      departureDate: map['departure_date'] != null
          ? DateTime.parse(map['departure_date'] as String)
          : null,
      arrivalDate: map['arrival_date'] != null
          ? DateTime.parse(map['arrival_date'] as String)
          : null,
      expectedDeliveryDate: map['expected_delivery_date'] != null
          ? DateTime.parse(map['expected_delivery_date'] as String)
          : null,
      containerDelivery: map['container_delivery'] != null
          ? DateTime.parse(map['container_delivery'] as String)
          : null,
      documentationDeadline: map['documentation_deadline'] != null
          ? DateTime.parse(map['documentation_deadline'] as String)
          : null,
      location: map['location'] as String?,
      brokerageManager: map['brokerage_manager'] as String?,
      agent: map['agent'] as String?,
      exporterShipper: map['exporter_shipper'] as String?,
      shipmentPriorityLevel: map['shipment_priority_level'] as String?,
      pickupTerminal: map['pickup_terminal'] as String?,
      portOfDelivery: map['port_of_delivery'] as String?,
      modeOfTransportation: map['mode_of_transportation'] as String?,
      modesOfTransportation: modes,
      shippingLine: map['shipping_line'] as String?,
      deliveryTerminal: map['delivery_terminal'] as String?,
      destinationCountry: map['destination_country'] as String?,
      vesselName: map['vessel_name'] as String?,
      voyageNumber: map['voyage_number'] as String?,
      bookingLogisticsNotes: map['booking_logistics_notes'] as String?,
      totalBrokerageFreight: (map['total_brokerage_freight'] as num?)?.toDouble(),
      incoterms: map['incoterms'] as String?,
      paymentTerms: map['payment_terms'] as String?,
      primaryCurrency: map['primary_currency'] as String?,
      exchangeRate: (map['exchange_rate'] as num?)?.toDouble(),
      invoiceGroup: map['invoice_group'] as String?,
      deliveryInspectionRequired: map['delivery_inspection_required'] == 1,
      maxContainerWeight: (map['max_container_weight'] as num?)?.toDouble(),
      avgContainerWeight: (map['avg_container_weight'] as num?)?.toDouble(),
      goods: map['goods'] as String?,
      sourcedFrom: map['sourced_from'] as String?,
      salesUom: map['sales_uom'] as String?,
      approxContainers: map['approx_containers'] as int?,
      hsScheduleBCodes: map['hs_schedule_b_codes'] as String?,
      bookingId: map['booking_id'] as String?,
      certificateOfOrigin: map['certificate_of_origin'] == 1,
      documentationStatus: map['documentation_status'] as String?,
      salesEstimated: (map['sales_estimated'] as num?)?.toDouble(),
      purchasesEstimated: (map['purchases_estimated'] as num?)?.toDouble(),
      freightEstimated: (map['freight_estimated'] as num?)?.toDouble(),
      revenueActual: (map['revenue_actual'] as num?)?.toDouble(),
      cogsActual: (map['cogs_actual'] as num?)?.toDouble(),
      freightBillsActual: (map['freight_bills_actual'] as num?)?.toDouble(),
      freightInvoicesActual: (map['freight_invoices_actual'] as num?)?.toDouble(),
      createdAt: map['created_at'] != null
          ? DateTime.parse(map['created_at'] as String)
          : null,
      updatedAt: map['updated_at'] != null
          ? DateTime.parse(map['updated_at'] as String)
          : null,
    );
  }
}
