enum BookingStatus { pending, confirmed, inTransit, delivered, cancelled }

extension BookingStatusLabel on BookingStatus {
  String get label {
    switch (this) {
      case BookingStatus.pending:
        return 'Pending';
      case BookingStatus.confirmed:
        return 'Confirmed';
      case BookingStatus.inTransit:
        return 'In Transit';
      case BookingStatus.delivered:
        return 'Delivered';
      case BookingStatus.cancelled:
        return 'Cancelled';
    }
  }
}

class Booking {
  final String id;
  final String name;
  final BookingStatus status;
  final String? brokerageId;
  final String? carrier;
  final String? bookingNumber;
  final String? modeOfTransportation;
  final String? shippingLine;
  final String? vesselName;
  final String? voyageNumber;
  final String? portOfLoading;
  final String? portOfDischarge;
  final String? pickupTerminal;
  final String? deliveryTerminal;
  final DateTime? etd; // estimated time of departure
  final DateTime? eta; // estimated time of arrival
  final String? notes;

  Booking({
    required this.id,
    required this.name,
    required this.status,
    this.brokerageId,
    this.carrier,
    this.bookingNumber,
    this.modeOfTransportation,
    this.shippingLine,
    this.vesselName,
    this.voyageNumber,
    this.portOfLoading,
    this.portOfDischarge,
    this.pickupTerminal,
    this.deliveryTerminal,
    this.etd,
    this.eta,
    this.notes,
  });
}
