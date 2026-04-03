import 'package:uuid/uuid.dart';

enum ContainerSize { ft20, ft40, ft40HC, ft45 }

extension ContainerSizeLabel on ContainerSize {
  String get label {
    switch (this) {
      case ContainerSize.ft20:
        return '20 ft';
      case ContainerSize.ft40:
        return '40 ft';
      case ContainerSize.ft40HC:
        return '40 High';
      case ContainerSize.ft45:
        return '45 ft';
    }
  }
}

enum ContainerDetailStatus {
  empty,
  loading,
  loaded,
  inTransit,
  atPort,
  customsClearance,
  delivered,
  completed,
}

extension ContainerDetailStatusLabel on ContainerDetailStatus {
  String get label {
    switch (this) {
      case ContainerDetailStatus.empty:
        return 'Empty';
      case ContainerDetailStatus.loading:
        return 'Loading';
      case ContainerDetailStatus.loaded:
        return 'Loaded';
      case ContainerDetailStatus.inTransit:
        return 'In Transit';
      case ContainerDetailStatus.atPort:
        return 'At Port';
      case ContainerDetailStatus.customsClearance:
        return 'Customs Clearance';
      case ContainerDetailStatus.delivered:
        return 'Delivered';
      case ContainerDetailStatus.completed:
        return 'Completed';
    }
  }
}

class ContainerStatusUpdate {
  final ContainerDetailStatus status;
  final String? location;
  final DateTime timestamp;
  final String? notes;

  ContainerStatusUpdate({
    required this.status,
    this.location,
    required this.timestamp,
    this.notes,
  });

  Map<String, dynamic> toMap() => {
        'status': status.name,
        'location': location,
        'timestamp': timestamp.toIso8601String(),
        'notes': notes,
      };

  factory ContainerStatusUpdate.fromMap(Map<String, dynamic> map) =>
      ContainerStatusUpdate(
        status: ContainerDetailStatus.values.firstWhere(
          (e) => e.name == map['status'],
          orElse: () => ContainerDetailStatus.inTransit,
        ),
        location: map['location'] as String?,
        timestamp: DateTime.parse(map['timestamp'] as String),
        notes: map['notes'] as String?,
      );
}

class ContainerDetail {
  final String id;
  final String brokerageId;
  final String? containerDetailNumber;
  final String? brokerageStatus;
  final ContainerDetailStatus? containerStatus;
  final ContainerSize? typeAndSize;
  final String? salesOrderNumber;
  final String? purchaseOrderNumber;
  final String? subsidiary;
  final double? containerTareWeight;
  final double? containerNetWeight;
  final String? sealNumber;
  final String? currentLocation;
  final DateTime? lastUpdated;
  final String? notes;

  ContainerDetail({
    String? id,
    required this.brokerageId,
    this.containerDetailNumber,
    this.brokerageStatus,
    this.containerStatus,
    this.typeAndSize,
    this.salesOrderNumber,
    this.purchaseOrderNumber,
    this.subsidiary,
    this.containerTareWeight,
    this.containerNetWeight,
    this.sealNumber,
    this.currentLocation,
    this.lastUpdated,
    this.notes,
  }) : id = id ?? const Uuid().v4();

  ContainerDetail copyWith({
    String? brokerageId,
    String? containerDetailNumber,
    String? brokerageStatus,
    ContainerDetailStatus? containerStatus,
    ContainerSize? typeAndSize,
    String? salesOrderNumber,
    String? purchaseOrderNumber,
    String? subsidiary,
    double? containerTareWeight,
    double? containerNetWeight,
    String? sealNumber,
    String? currentLocation,
    DateTime? lastUpdated,
    String? notes,
  }) {
    return ContainerDetail(
      id: id,
      brokerageId: brokerageId ?? this.brokerageId,
      containerDetailNumber: containerDetailNumber ?? this.containerDetailNumber,
      brokerageStatus: brokerageStatus ?? this.brokerageStatus,
      containerStatus: containerStatus ?? this.containerStatus,
      typeAndSize: typeAndSize ?? this.typeAndSize,
      salesOrderNumber: salesOrderNumber ?? this.salesOrderNumber,
      purchaseOrderNumber: purchaseOrderNumber ?? this.purchaseOrderNumber,
      subsidiary: subsidiary ?? this.subsidiary,
      containerTareWeight: containerTareWeight ?? this.containerTareWeight,
      containerNetWeight: containerNetWeight ?? this.containerNetWeight,
      sealNumber: sealNumber ?? this.sealNumber,
      currentLocation: currentLocation ?? this.currentLocation,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      notes: notes ?? this.notes,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'brokerage_id': brokerageId,
      'container_detail_number': containerDetailNumber,
      'brokerage_status': brokerageStatus,
      'container_status': containerStatus?.name,
      'type_and_size': typeAndSize?.name,
      'sales_order_number': salesOrderNumber,
      'purchase_order_number': purchaseOrderNumber,
      'subsidiary': subsidiary,
      'container_tare_weight': containerTareWeight,
      'container_net_weight': containerNetWeight,
      'seal_number': sealNumber,
      'current_location': currentLocation,
      'last_updated': lastUpdated?.toIso8601String(),
      'notes': notes,
    };
  }

  factory ContainerDetail.fromMap(Map<String, dynamic> map) {
    return ContainerDetail(
      id: map['id'] as String,
      brokerageId: map['brokerage_id'] as String,
      containerDetailNumber: map['container_detail_number'] as String?,
      brokerageStatus: map['brokerage_status'] as String?,
      containerStatus: map['container_status'] != null
          ? ContainerDetailStatus.values.firstWhere(
              (e) => e.name == map['container_status'],
              orElse: () => ContainerDetailStatus.inTransit,
            )
          : null,
      typeAndSize: map['type_and_size'] != null
          ? ContainerSize.values.firstWhere(
              (e) => e.name == map['type_and_size'],
              orElse: () => ContainerSize.ft40,
            )
          : null,
      salesOrderNumber: map['sales_order_number'] as String?,
      purchaseOrderNumber: map['purchase_order_number'] as String?,
      subsidiary: map['subsidiary'] as String?,
      containerTareWeight: (map['container_tare_weight'] as num?)?.toDouble(),
      containerNetWeight: (map['container_net_weight'] as num?)?.toDouble(),
      sealNumber: map['seal_number'] as String?,
      currentLocation: map['current_location'] as String?,
      lastUpdated: map['last_updated'] != null
          ? DateTime.parse(map['last_updated'] as String)
          : null,
      notes: map['notes'] as String?,
    );
  }
}
