enum ContainerStatus { empty, loading, loaded, inTransit, atPort, delivered }

extension ContainerStatusLabel on ContainerStatus {
  String get label {
    switch (this) {
      case ContainerStatus.empty:
        return 'Empty';
      case ContainerStatus.loading:
        return 'Loading';
      case ContainerStatus.loaded:
        return 'Loaded';
      case ContainerStatus.inTransit:
        return 'In Transit';
      case ContainerStatus.atPort:
        return 'At Port';
      case ContainerStatus.delivered:
        return 'Delivered';
    }
  }
}

class BrokerageContainer {
  final String id;
  final String containerNumber;
  final ContainerStatus status;
  final String? brokerageId;
  final String? bookingId;
  final String? containerType; // 20ft, 40ft, 40ft HC, etc.
  final double? tareWeight;
  final double? grossWeight;
  final double? netWeight;
  final String? weightUom;
  final String? sealNumber;
  final String? currentLocation;
  final DateTime? loadingDate;
  final DateTime? deliveryDate;
  final String? notes;

  BrokerageContainer({
    required this.id,
    required this.containerNumber,
    required this.status,
    this.brokerageId,
    this.bookingId,
    this.containerType,
    this.tareWeight,
    this.grossWeight,
    this.netWeight,
    this.weightUom,
    this.sealNumber,
    this.currentLocation,
    this.loadingDate,
    this.deliveryDate,
    this.notes,
  });
}
