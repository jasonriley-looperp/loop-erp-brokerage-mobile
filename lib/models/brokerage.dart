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
  final String? modeOfTransportation;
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

  // Documentation
  final bool certificateOfOrigin;
  final String? documentationStatus;

  Brokerage({
    required this.id,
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
    this.certificateOfOrigin = false,
    this.documentationStatus,
  });
}
