import '../../models/brokerage.dart';
import '../../models/logistics_line.dart';
import '../../models/container_detail.dart';
import '../../models/brokerage_document.dart';
import '../../models/transaction.dart';

/// Abstract repository — swap implementations for Local (Phase I) or NetSuite (Phase II)
abstract class BrokerageRepository {
  // ── Brokerages ──────────────────────────────────────────────────────────────
  Future<List<Brokerage>> getAll();
  Future<Brokerage?> getById(String id);
  Future<String> create(Brokerage brokerage);
  Future<void> update(Brokerage brokerage);
  Future<void> delete(String id);

  // ── Logistics Lines ─────────────────────────────────────────────────────────
  Future<List<LogisticsLine>> getLogisticsLines(String brokerageId);
  Future<String> createLogisticsLine(LogisticsLine line);
  Future<void> updateLogisticsLine(LogisticsLine line);
  Future<void> deleteLogisticsLine(String id);

  // ── Container Details ───────────────────────────────────────────────────────
  Future<List<ContainerDetail>> getContainerDetails(String brokerageId);
  Future<String> createContainerDetail(ContainerDetail detail);
  Future<void> updateContainerDetail(ContainerDetail detail);
  Future<void> deleteContainerDetail(String id);

  // ── Documents ───────────────────────────────────────────────────────────────
  Future<List<BrokerageDocument>> getDocuments(String brokerageId);
  Future<String> createDocument(BrokerageDocument document);
  Future<void> updateDocument(BrokerageDocument document);
  Future<void> deleteDocument(String id);

  // ── Transactions ─────────────────────────────────────────────────────────────
  Future<List<BrokerageTransaction>> getTransactions(String brokerageId);
  Future<String> createTransaction(BrokerageTransaction transaction);
  Future<void> updateTransaction(BrokerageTransaction transaction);
  Future<void> deleteTransaction(String id);
}
