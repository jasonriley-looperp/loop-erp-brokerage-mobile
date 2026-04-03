import '../database/database_helper.dart';
import '../../models/brokerage.dart';
import '../../models/logistics_line.dart';
import '../../models/container_detail.dart';
import '../../models/brokerage_document.dart';
import '../../models/transaction.dart';
import 'brokerage_repository.dart';

class LocalBrokerageRepository implements BrokerageRepository {
  final DatabaseHelper _db;

  LocalBrokerageRepository(this._db);

  // ── Brokerages ──────────────────────────────────────────────────────────────

  @override
  Future<List<Brokerage>> getAll() async {
    final rows = await _db.queryAll('brokerages', orderBy: 'updated_at DESC');
    return rows.map(Brokerage.fromMap).toList();
  }

  @override
  Future<Brokerage?> getById(String id) async {
    final row = await _db.queryById('brokerages', id);
    return row != null ? Brokerage.fromMap(row) : null;
  }

  @override
  Future<String> create(Brokerage brokerage) async {
    return _db.insert('brokerages', brokerage.toMap());
  }

  @override
  Future<void> update(Brokerage brokerage) async {
    await _db.update('brokerages', brokerage.copyWith().toMap());
  }

  @override
  Future<void> delete(String id) async {
    await _db.delete('brokerages', id);
  }

  // ── Logistics Lines ─────────────────────────────────────────────────────────

  @override
  Future<List<LogisticsLine>> getLogisticsLines(String brokerageId) async {
    final rows = await _db.queryWhere(
      'logistics_lines',
      'brokerage_id = ?',
      [brokerageId],
      orderBy: 'rowid ASC',
    );
    return rows.map(LogisticsLine.fromMap).toList();
  }

  @override
  Future<String> createLogisticsLine(LogisticsLine line) async {
    return _db.insert('logistics_lines', line.toMap());
  }

  @override
  Future<void> updateLogisticsLine(LogisticsLine line) async {
    await _db.update('logistics_lines', line.toMap());
  }

  @override
  Future<void> deleteLogisticsLine(String id) async {
    await _db.delete('logistics_lines', id);
  }

  // ── Container Details ───────────────────────────────────────────────────────

  @override
  Future<List<ContainerDetail>> getContainerDetails(String brokerageId) async {
    final rows = await _db.queryWhere(
      'container_details',
      'brokerage_id = ?',
      [brokerageId],
      orderBy: 'rowid ASC',
    );
    return rows.map(ContainerDetail.fromMap).toList();
  }

  @override
  Future<String> createContainerDetail(ContainerDetail detail) async {
    return _db.insert('container_details', detail.toMap());
  }

  @override
  Future<void> updateContainerDetail(ContainerDetail detail) async {
    await _db.update('container_details', detail.toMap());
  }

  @override
  Future<void> deleteContainerDetail(String id) async {
    await _db.delete('container_details', id);
  }

  // ── Documents ───────────────────────────────────────────────────────────────

  @override
  Future<List<BrokerageDocument>> getDocuments(String brokerageId) async {
    final rows = await _db.queryWhere(
      'brokerage_documents',
      'brokerage_id = ?',
      [brokerageId],
      orderBy: 'upload_date DESC',
    );
    return rows.map(BrokerageDocument.fromMap).toList();
  }

  @override
  Future<String> createDocument(BrokerageDocument document) async {
    return _db.insert('brokerage_documents', document.toMap());
  }

  @override
  Future<void> updateDocument(BrokerageDocument document) async {
    await _db.update('brokerage_documents', document.toMap());
  }

  @override
  Future<void> deleteDocument(String id) async {
    await _db.delete('brokerage_documents', id);
  }

  // ── Transactions ─────────────────────────────────────────────────────────────

  @override
  Future<List<BrokerageTransaction>> getTransactions(String brokerageId) async {
    final rows = await _db.queryWhere(
      'brokerage_transactions',
      'brokerage_id = ?',
      [brokerageId],
      orderBy: 'transaction_date DESC',
    );
    return rows.map(BrokerageTransaction.fromMap).toList();
  }

  @override
  Future<String> createTransaction(BrokerageTransaction transaction) async {
    return _db.insert('brokerage_transactions', transaction.toMap());
  }

  @override
  Future<void> updateTransaction(BrokerageTransaction transaction) async {
    await _db.update('brokerage_transactions', transaction.toMap());
  }

  @override
  Future<void> deleteTransaction(String id) async {
    await _db.delete('brokerage_transactions', id);
  }
}
