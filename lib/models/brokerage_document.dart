import 'package:uuid/uuid.dart';

enum DocumentType {
  billOfLading,
  proformaInvoice,
  commercialInvoice,
  packingList,
  certificateOfOrigin,
  exportLicense,
  letterOfCredit,
  insuranceCertificate,
  customsDeclaration,
  wasteComplianceCert,
  qualityCertificate,
  weightCertificate,
  contractSales,
  contractPurchase,
  settlementStatement,
  other,
}

extension DocumentTypeLabel on DocumentType {
  String get label {
    switch (this) {
      case DocumentType.billOfLading:
        return 'Bill of Lading';
      case DocumentType.proformaInvoice:
        return 'Proforma Invoice';
      case DocumentType.commercialInvoice:
        return 'Commercial Invoice';
      case DocumentType.packingList:
        return 'Packing List';
      case DocumentType.certificateOfOrigin:
        return 'Certificate of Origin';
      case DocumentType.exportLicense:
        return 'Export License';
      case DocumentType.letterOfCredit:
        return 'Letter of Credit';
      case DocumentType.insuranceCertificate:
        return 'Insurance Certificate';
      case DocumentType.customsDeclaration:
        return 'Customs Declaration';
      case DocumentType.wasteComplianceCert:
        return 'Waste Compliance Certificate';
      case DocumentType.qualityCertificate:
        return 'Quality Certificate';
      case DocumentType.weightCertificate:
        return 'Weight Certificate';
      case DocumentType.contractSales:
        return 'Sales Contract';
      case DocumentType.contractPurchase:
        return 'Purchase Contract';
      case DocumentType.settlementStatement:
        return 'Settlement Statement';
      case DocumentType.other:
        return 'Other';
    }
  }
}

class BrokerageDocument {
  final String id;
  final String brokerageId;
  final String fileName;
  final DocumentType documentType;
  final String? localPath;
  final int? fileSize; // bytes
  final String? mimeType;
  final DateTime uploadDate;
  final String? uploadedBy;
  final String? notes;
  // Phase II: NS File Cabinet reference
  final String? nsFileId;
  final String? nsFileUrl;

  BrokerageDocument({
    String? id,
    required this.brokerageId,
    required this.fileName,
    this.documentType = DocumentType.other,
    this.localPath,
    this.fileSize,
    this.mimeType,
    DateTime? uploadDate,
    this.uploadedBy,
    this.notes,
    this.nsFileId,
    this.nsFileUrl,
  })  : id = id ?? const Uuid().v4(),
        uploadDate = uploadDate ?? DateTime.now();

  BrokerageDocument copyWith({
    String? brokerageId,
    String? fileName,
    DocumentType? documentType,
    String? localPath,
    int? fileSize,
    String? mimeType,
    DateTime? uploadDate,
    String? uploadedBy,
    String? notes,
    String? nsFileId,
    String? nsFileUrl,
  }) {
    return BrokerageDocument(
      id: id,
      brokerageId: brokerageId ?? this.brokerageId,
      fileName: fileName ?? this.fileName,
      documentType: documentType ?? this.documentType,
      localPath: localPath ?? this.localPath,
      fileSize: fileSize ?? this.fileSize,
      mimeType: mimeType ?? this.mimeType,
      uploadDate: uploadDate ?? this.uploadDate,
      uploadedBy: uploadedBy ?? this.uploadedBy,
      notes: notes ?? this.notes,
      nsFileId: nsFileId ?? this.nsFileId,
      nsFileUrl: nsFileUrl ?? this.nsFileUrl,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'brokerage_id': brokerageId,
      'file_name': fileName,
      'document_type': documentType.name,
      'local_path': localPath,
      'file_size': fileSize,
      'mime_type': mimeType,
      'upload_date': uploadDate.toIso8601String(),
      'uploaded_by': uploadedBy,
      'notes': notes,
      'ns_file_id': nsFileId,
      'ns_file_url': nsFileUrl,
    };
  }

  factory BrokerageDocument.fromMap(Map<String, dynamic> map) {
    return BrokerageDocument(
      id: map['id'] as String,
      brokerageId: map['brokerage_id'] as String,
      fileName: map['file_name'] as String,
      documentType: DocumentType.values.firstWhere(
        (e) => e.name == map['document_type'],
        orElse: () => DocumentType.other,
      ),
      localPath: map['local_path'] as String?,
      fileSize: map['file_size'] as int?,
      mimeType: map['mime_type'] as String?,
      uploadDate: DateTime.parse(map['upload_date'] as String),
      uploadedBy: map['uploaded_by'] as String?,
      notes: map['notes'] as String?,
      nsFileId: map['ns_file_id'] as String?,
      nsFileUrl: map['ns_file_url'] as String?,
    );
  }
}
