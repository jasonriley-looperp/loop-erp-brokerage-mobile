import 'package:uuid/uuid.dart';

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
  final DateTime? etd;
  final DateTime? eta;
  final String? notes;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Booking({
    String? id,
    required this.name,
    required this.status,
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
    this.createdAt,
    this.updatedAt,
  }) : id = id ?? const Uuid().v4();

  Booking copyWith({
    String? name,
    BookingStatus? status,
    String? carrier,
    String? bookingNumber,
    String? modeOfTransportation,
    String? shippingLine,
    String? vesselName,
    String? voyageNumber,
    String? portOfLoading,
    String? portOfDischarge,
    String? pickupTerminal,
    String? deliveryTerminal,
    DateTime? etd,
    DateTime? eta,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Booking(
      id: id,
      name: name ?? this.name,
      status: status ?? this.status,
      carrier: carrier ?? this.carrier,
      bookingNumber: bookingNumber ?? this.bookingNumber,
      modeOfTransportation: modeOfTransportation ?? this.modeOfTransportation,
      shippingLine: shippingLine ?? this.shippingLine,
      vesselName: vesselName ?? this.vesselName,
      voyageNumber: voyageNumber ?? this.voyageNumber,
      portOfLoading: portOfLoading ?? this.portOfLoading,
      portOfDischarge: portOfDischarge ?? this.portOfDischarge,
      pickupTerminal: pickupTerminal ?? this.pickupTerminal,
      deliveryTerminal: deliveryTerminal ?? this.deliveryTerminal,
      etd: etd ?? this.etd,
      eta: eta ?? this.eta,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'status': status.name,
      'carrier': carrier,
      'booking_number': bookingNumber,
      'mode_of_transportation': modeOfTransportation,
      'shipping_line': shippingLine,
      'vessel_name': vesselName,
      'voyage_number': voyageNumber,
      'port_of_loading': portOfLoading,
      'port_of_discharge': portOfDischarge,
      'pickup_terminal': pickupTerminal,
      'delivery_terminal': deliveryTerminal,
      'etd': etd?.toIso8601String(),
      'eta': eta?.toIso8601String(),
      'notes': notes,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  factory Booking.fromMap(Map<String, dynamic> map) {
    return Booking(
      id: map['id'] as String,
      name: map['name'] as String,
      status: BookingStatus.values.firstWhere(
        (e) => e.name == map['status'],
        orElse: () => BookingStatus.pending,
      ),
      carrier: map['carrier'] as String?,
      bookingNumber: map['booking_number'] as String?,
      modeOfTransportation: map['mode_of_transportation'] as String?,
      shippingLine: map['shipping_line'] as String?,
      vesselName: map['vessel_name'] as String?,
      voyageNumber: map['voyage_number'] as String?,
      portOfLoading: map['port_of_loading'] as String?,
      portOfDischarge: map['port_of_discharge'] as String?,
      pickupTerminal: map['pickup_terminal'] as String?,
      deliveryTerminal: map['delivery_terminal'] as String?,
      etd: map['etd'] != null ? DateTime.parse(map['etd'] as String) : null,
      eta: map['eta'] != null ? DateTime.parse(map['eta'] as String) : null,
      notes: map['notes'] as String?,
      createdAt: map['created_at'] != null
          ? DateTime.parse(map['created_at'] as String)
          : null,
      updatedAt: map['updated_at'] != null
          ? DateTime.parse(map['updated_at'] as String)
          : null,
    );
  }
}
