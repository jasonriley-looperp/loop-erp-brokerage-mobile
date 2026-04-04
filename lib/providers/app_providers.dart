import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/database/database_helper.dart';
import '../data/repositories/brokerage_repository.dart';
import '../data/repositories/local_brokerage_repository.dart';
import '../models/brokerage.dart';
import '../models/logistics_line.dart';
import '../models/container_detail.dart';
import '../models/brokerage_document.dart';
import '../models/transaction.dart';

// ── Infrastructure ────────────────────────────────────────────────────────────

final databaseHelperProvider = Provider<DatabaseHelper>((ref) {
  return DatabaseHelper.instance;
});

final brokerageRepositoryProvider = Provider<BrokerageRepository>((ref) {
  final db = ref.watch(databaseHelperProvider);
  return LocalBrokerageRepository(db);
  // Phase II: swap to NetSuiteBrokerageRepository(db, nsClient)
});

// ── Brokerage List ────────────────────────────────────────────────────────────

class BrokerageListNotifier extends StateNotifier<AsyncValue<List<Brokerage>>> {
  final BrokerageRepository _repo;

  BrokerageListNotifier(this._repo) : super(const AsyncValue.loading()) {
    load();
  }

  Future<void> load() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _repo.getAll());
  }

  Future<void> create(Brokerage brokerage) async {
    await _repo.create(brokerage);
    await load();
  }

  Future<void> update(Brokerage brokerage) async {
    await _repo.update(brokerage);
    await load();
  }

  Future<void> delete(String id) async {
    await _repo.delete(id);
    await load();
  }
}

final brokerageListProvider =
    StateNotifierProvider<BrokerageListNotifier, AsyncValue<List<Brokerage>>>(
  (ref) => BrokerageListNotifier(ref.watch(brokerageRepositoryProvider)),
);

// ── Single Brokerage Detail ───────────────────────────────────────────────────

final brokerageDetailProvider =
    FutureProvider.family<Brokerage?, String>((ref, id) async {
  final repo = ref.watch(brokerageRepositoryProvider);
  return repo.getById(id);
});

// ── Logistics Lines ───────────────────────────────────────────────────────────

class LogisticsLinesNotifier
    extends StateNotifier<AsyncValue<List<LogisticsLine>>> {
  final BrokerageRepository _repo;
  final String brokerageId;

  LogisticsLinesNotifier(this._repo, this.brokerageId)
      : super(const AsyncValue.loading()) {
    load();
  }

  Future<void> load() async {
    state = const AsyncValue.loading();
    state =
        await AsyncValue.guard(() => _repo.getLogisticsLines(brokerageId));
  }

  Future<void> create(LogisticsLine line) async {
    await _repo.createLogisticsLine(line);
    await load();
  }

  Future<void> update(LogisticsLine line) async {
    await _repo.updateLogisticsLine(line);
    await load();
  }

  Future<void> delete(String id) async {
    await _repo.deleteLogisticsLine(id);
    await load();
  }
}

final logisticsLinesProvider = StateNotifierProvider.family<
    LogisticsLinesNotifier, AsyncValue<List<LogisticsLine>>, String>(
  (ref, brokerageId) => LogisticsLinesNotifier(
      ref.watch(brokerageRepositoryProvider), brokerageId),
);

// ── Container Details ─────────────────────────────────────────────────────────

class ContainerDetailsNotifier
    extends StateNotifier<AsyncValue<List<ContainerDetail>>> {
  final BrokerageRepository _repo;
  final String brokerageId;

  ContainerDetailsNotifier(this._repo, this.brokerageId)
      : super(const AsyncValue.loading()) {
    load();
  }

  Future<void> load() async {
    state = const AsyncValue.loading();
    state =
        await AsyncValue.guard(() => _repo.getContainerDetails(brokerageId));
  }

  Future<void> create(ContainerDetail detail) async {
    await _repo.createContainerDetail(detail);
    await load();
  }

  Future<void> update(ContainerDetail detail) async {
    await _repo.updateContainerDetail(detail);
    await load();
  }

  Future<void> delete(String id) async {
    await _repo.deleteContainerDetail(id);
    await load();
  }
}

final containerDetailsProvider = StateNotifierProvider.family<
    ContainerDetailsNotifier, AsyncValue<List<ContainerDetail>>, String>(
  (ref, brokerageId) => ContainerDetailsNotifier(
      ref.watch(brokerageRepositoryProvider), brokerageId),
);

// ── Documents ─────────────────────────────────────────────────────────────────

class BrokerageDocumentsNotifier
    extends StateNotifier<AsyncValue<List<BrokerageDocument>>> {
  final BrokerageRepository _repo;
  final String brokerageId;

  BrokerageDocumentsNotifier(this._repo, this.brokerageId)
      : super(const AsyncValue.loading()) {
    load();
  }

  Future<void> load() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _repo.getDocuments(brokerageId));
  }

  Future<void> create(BrokerageDocument document) async {
    await _repo.createDocument(document);
    await load();
  }

  Future<void> delete(String id) async {
    await _repo.deleteDocument(id);
    await load();
  }
}

final brokerageDocumentsProvider = StateNotifierProvider.family<
    BrokerageDocumentsNotifier,
    AsyncValue<List<BrokerageDocument>>,
    String>(
  (ref, brokerageId) => BrokerageDocumentsNotifier(
      ref.watch(brokerageRepositoryProvider), brokerageId),
);

// ── Transactions ──────────────────────────────────────────────────────────────

class BrokerageTransactionsNotifier
    extends StateNotifier<AsyncValue<List<BrokerageTransaction>>> {
  final BrokerageRepository _repo;
  final String brokerageId;

  BrokerageTransactionsNotifier(this._repo, this.brokerageId)
      : super(const AsyncValue.loading()) {
    load();
  }

  Future<void> load() async {
    state = const AsyncValue.loading();
    state =
        await AsyncValue.guard(() => _repo.getTransactions(brokerageId));
  }

  Future<void> create(BrokerageTransaction transaction) async {
    await _repo.createTransaction(transaction);
    await load();
  }

  Future<void> update(BrokerageTransaction transaction) async {
    await _repo.updateTransaction(transaction);
    await load();
  }

  Future<void> delete(String id) async {
    await _repo.deleteTransaction(id);
    await load();
  }
}

final brokerageTransactionsProvider = StateNotifierProvider.family<
    BrokerageTransactionsNotifier,
    AsyncValue<List<BrokerageTransaction>>,
    String>(
  (ref, brokerageId) => BrokerageTransactionsNotifier(
      ref.watch(brokerageRepositoryProvider), brokerageId),
);

// ── Booking Lookup ────────────────────────────────────────────────────────────
final bookingByIdProvider = FutureProvider.family<Map<String, dynamic>?, String>((ref, id) async {
  final db = ref.watch(databaseHelperProvider);
  return db.queryById('bookings', id);
});
