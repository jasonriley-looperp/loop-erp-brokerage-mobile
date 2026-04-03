enum FreightStatus { quoted, booked, inTransit, delivered, invoiced }

extension FreightStatusLabel on FreightStatus {
  String get label {
    switch (this) {
      case FreightStatus.quoted:
        return 'Quoted';
      case FreightStatus.booked:
        return 'Booked';
      case FreightStatus.inTransit:
        return 'In Transit';
      case FreightStatus.delivered:
        return 'Delivered';
      case FreightStatus.invoiced:
        return 'Invoiced';
    }
  }
}

class Freight {
  final String id;
  final String name;
  final FreightStatus status;
  final String? brokerageId;
  final String? carrier;
  final String? freightType; // Ocean, Air, Truck, Rail
  final String? origin;
  final String? destination;
  final double? freightCost;
  final String? currency;
  final double? weight;
  final String? weightUom;
  final int? numberOfContainers;
  final String? trackingNumber;
  final DateTime? pickupDate;
  final DateTime? deliveryDate;
  final String? notes;

  Freight({
    required this.id,
    required this.name,
    required this.status,
    this.brokerageId,
    this.carrier,
    this.freightType,
    this.origin,
    this.destination,
    this.freightCost,
    this.currency,
    this.weight,
    this.weightUom,
    this.numberOfContainers,
    this.trackingNumber,
    this.pickupDate,
    this.deliveryDate,
    this.notes,
  });
}
