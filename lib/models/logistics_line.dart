import 'package:uuid/uuid.dart';

enum ModeOfTransport { truck, vessel, rail, air, multiModal }

extension ModeOfTransportLabel on ModeOfTransport {
  String get label {
    switch (this) {
      case ModeOfTransport.truck:
        return 'Truck';
      case ModeOfTransport.vessel:
        return 'Vessel';
      case ModeOfTransport.rail:
        return 'Rail';
      case ModeOfTransport.air:
        return 'Air';
      case ModeOfTransport.multiModal:
        return 'Multi-Modal';
    }
  }
}

enum FreightRateType { flat, perContainer, perWeight }

extension FreightRateTypeLabel on FreightRateType {
  String get label {
    switch (this) {
      case FreightRateType.flat:
        return 'Flat';
      case FreightRateType.perContainer:
        return 'Per Container';
      case FreightRateType.perWeight:
        return 'Per Weight';
    }
  }
}

class LogisticsLine {
  final String id;
  final String brokerageId;
  final DateTime? date;
  final bool perContainerDetail;
  final bool perBrokerage;
  final String? vendorFreightCompany;
  final String? item;
  final String? fromLocation;
  final String? toLocation;
  final ModeOfTransport? mot;
  final FreightRateType freightRateBy;
  final double? rate;
  final String? uom;
  final DateTime? expirationDate;

  LogisticsLine({
    String? id,
    required this.brokerageId,
    this.date,
    this.perContainerDetail = false,
    this.perBrokerage = false,
    this.vendorFreightCompany,
    this.item,
    this.fromLocation,
    this.toLocation,
    this.mot,
    this.freightRateBy = FreightRateType.flat,
    this.rate,
    this.uom,
    this.expirationDate,
  }) : id = id ?? const Uuid().v4();

  LogisticsLine copyWith({
    String? brokerageId,
    DateTime? date,
    bool? perContainerDetail,
    bool? perBrokerage,
    String? vendorFreightCompany,
    String? item,
    String? fromLocation,
    String? toLocation,
    ModeOfTransport? mot,
    FreightRateType? freightRateBy,
    double? rate,
    String? uom,
    DateTime? expirationDate,
  }) {
    return LogisticsLine(
      id: id,
      brokerageId: brokerageId ?? this.brokerageId,
      date: date ?? this.date,
      perContainerDetail: perContainerDetail ?? this.perContainerDetail,
      perBrokerage: perBrokerage ?? this.perBrokerage,
      vendorFreightCompany: vendorFreightCompany ?? this.vendorFreightCompany,
      item: item ?? this.item,
      fromLocation: fromLocation ?? this.fromLocation,
      toLocation: toLocation ?? this.toLocation,
      mot: mot ?? this.mot,
      freightRateBy: freightRateBy ?? this.freightRateBy,
      rate: rate ?? this.rate,
      uom: uom ?? this.uom,
      expirationDate: expirationDate ?? this.expirationDate,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'brokerage_id': brokerageId,
      'date': date?.toIso8601String(),
      'per_container_detail': perContainerDetail ? 1 : 0,
      'per_brokerage': perBrokerage ? 1 : 0,
      'vendor_freight_company': vendorFreightCompany,
      'item': item,
      'from_location': fromLocation,
      'to_location': toLocation,
      'mot': mot?.name,
      'freight_rate_by': freightRateBy.name,
      'rate': rate,
      'uom': uom,
      'expiration_date': expirationDate?.toIso8601String(),
    };
  }

  factory LogisticsLine.fromMap(Map<String, dynamic> map) {
    return LogisticsLine(
      id: map['id'] as String,
      brokerageId: map['brokerage_id'] as String,
      date: map['date'] != null ? DateTime.parse(map['date'] as String) : null,
      perContainerDetail: map['per_container_detail'] == 1,
      perBrokerage: map['per_brokerage'] == 1,
      vendorFreightCompany: map['vendor_freight_company'] as String?,
      item: map['item'] as String?,
      fromLocation: map['from_location'] as String?,
      toLocation: map['to_location'] as String?,
      mot: map['mot'] != null
          ? ModeOfTransport.values.firstWhere(
              (e) => e.name == map['mot'],
              orElse: () => ModeOfTransport.truck,
            )
          : null,
      freightRateBy: FreightRateType.values.firstWhere(
        (e) => e.name == map['freight_rate_by'],
        orElse: () => FreightRateType.flat,
      ),
      rate: (map['rate'] as num?)?.toDouble(),
      uom: map['uom'] as String?,
      expirationDate: map['expiration_date'] != null
          ? DateTime.parse(map['expiration_date'] as String)
          : null,
    );
  }
}
