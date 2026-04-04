import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static const _dbName = 'loop_erp_brokerage.db';
  static const _dbVersion = 2;

  DatabaseHelper._();
  static final DatabaseHelper instance = DatabaseHelper._();

  Database? _db;

  Future<Database> get database async {
    _db ??= await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);
    return openDatabase(
      path,
      version: _dbVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
      onConfigure: (db) async => db.execute('PRAGMA foreign_keys = ON'),
    );
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('ALTER TABLE brokerages ADD COLUMN booking_id TEXT');
    }
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute(_createBrokerages);
    await db.execute(_createLogisticsLines);
    await db.execute(_createContainerDetails);
    await db.execute(_createBrokerageTransactions);
    await db.execute(_createBrokerageDocuments);
    await db.execute(_createQuotes);
    await db.execute(_createBookings);
    await db.execute(_createFreightRecords);
    await db.execute(_createContainers);
    await db.execute(_createActivityLog);
  }

  // ── Table Schemas ────────────────────────────────────────────────────────────

  static const _createBrokerages = '''
    CREATE TABLE brokerages (
      id TEXT PRIMARY KEY,
      name TEXT NOT NULL,
      type TEXT NOT NULL,
      status TEXT NOT NULL,
      customer TEXT,
      consignee TEXT,
      subsidiary TEXT,
      sales_contract_no TEXT,
      sales_order_no TEXT,
      customer_reference_no TEXT,
      export_license_no TEXT,
      domestic_brokerage INTEGER DEFAULT 0,
      export_brokerage INTEGER DEFAULT 0,
      final_delivery_confirmation INTEGER DEFAULT 0,
      customer_approval INTEGER DEFAULT 0,
      lc_required INTEGER DEFAULT 0,
      lc_number TEXT,
      customs_broker TEXT,
      customs_contact_info TEXT,
      brokerage_notes TEXT,
      brokerage_ticket_date TEXT,
      confirmation_date TEXT,
      erd TEXT,
      cutoff_date TEXT,
      departure_date TEXT,
      arrival_date TEXT,
      expected_delivery_date TEXT,
      container_delivery TEXT,
      documentation_deadline TEXT,
      location TEXT,
      brokerage_manager TEXT,
      agent TEXT,
      exporter_shipper TEXT,
      shipment_priority_level TEXT,
      pickup_terminal TEXT,
      port_of_delivery TEXT,
      mode_of_transportation TEXT,
      modes_of_transportation TEXT,
      shipping_line TEXT,
      delivery_terminal TEXT,
      destination_country TEXT,
      vessel_name TEXT,
      voyage_number TEXT,
      booking_logistics_notes TEXT,
      total_brokerage_freight REAL,
      incoterms TEXT,
      payment_terms TEXT,
      primary_currency TEXT,
      exchange_rate REAL,
      invoice_group TEXT,
      delivery_inspection_required INTEGER DEFAULT 0,
      max_container_weight REAL,
      avg_container_weight REAL,
      goods TEXT,
      sourced_from TEXT,
      sales_uom TEXT,
      approx_containers INTEGER,
      hs_schedule_b_codes TEXT,
      certificate_of_origin INTEGER DEFAULT 0,
      documentation_status TEXT,
      booking_id TEXT,
      sales_estimated REAL,
      purchases_estimated REAL,
      freight_estimated REAL,
      revenue_actual REAL,
      cogs_actual REAL,
      freight_bills_actual REAL,
      freight_invoices_actual REAL,
      created_at TEXT,
      updated_at TEXT
    )
  ''';

  static const _createLogisticsLines = '''
    CREATE TABLE logistics_lines (
      id TEXT PRIMARY KEY,
      brokerage_id TEXT NOT NULL,
      date TEXT,
      per_container_detail INTEGER DEFAULT 0,
      per_brokerage INTEGER DEFAULT 0,
      vendor_freight_company TEXT,
      item TEXT,
      from_location TEXT,
      to_location TEXT,
      mot TEXT,
      freight_rate_by TEXT DEFAULT 'flat',
      rate REAL,
      uom TEXT,
      expiration_date TEXT,
      FOREIGN KEY (brokerage_id) REFERENCES brokerages(id) ON DELETE CASCADE
    )
  ''';

  static const _createContainerDetails = '''
    CREATE TABLE container_details (
      id TEXT PRIMARY KEY,
      brokerage_id TEXT NOT NULL,
      container_detail_number TEXT,
      brokerage_status TEXT,
      container_status TEXT,
      type_and_size TEXT,
      sales_order_number TEXT,
      purchase_order_number TEXT,
      subsidiary TEXT,
      container_tare_weight REAL,
      container_net_weight REAL,
      seal_number TEXT,
      current_location TEXT,
      last_updated TEXT,
      notes TEXT,
      FOREIGN KEY (brokerage_id) REFERENCES brokerages(id) ON DELETE CASCADE
    )
  ''';

  static const _createBrokerageTransactions = '''
    CREATE TABLE brokerage_transactions (
      id TEXT PRIMARY KEY,
      name TEXT NOT NULL,
      type TEXT NOT NULL,
      ns_type TEXT DEFAULT 'other',
      status TEXT NOT NULL,
      brokerage_id TEXT,
      counterparty TEXT,
      material TEXT,
      quantity REAL,
      uom TEXT,
      unit_price REAL,
      total_amount REAL,
      currency TEXT,
      transaction_date TEXT,
      document_number TEXT,
      invoice_no TEXT,
      memo TEXT,
      is_freight INTEGER DEFAULT 0,
      notes TEXT,
      created_at TEXT,
      FOREIGN KEY (brokerage_id) REFERENCES brokerages(id) ON DELETE SET NULL
    )
  ''';

  static const _createBrokerageDocuments = '''
    CREATE TABLE brokerage_documents (
      id TEXT PRIMARY KEY,
      brokerage_id TEXT NOT NULL,
      file_name TEXT NOT NULL,
      document_type TEXT DEFAULT 'other',
      local_path TEXT,
      file_size INTEGER,
      mime_type TEXT,
      upload_date TEXT,
      uploaded_by TEXT,
      notes TEXT,
      ns_file_id TEXT,
      ns_file_url TEXT,
      FOREIGN KEY (brokerage_id) REFERENCES brokerages(id) ON DELETE CASCADE
    )
  ''';

  static const _createQuotes = '''
    CREATE TABLE quotes (
      id TEXT PRIMARY KEY,
      brokerage_id TEXT,
      status TEXT NOT NULL,
      customer TEXT,
      material TEXT,
      quantity REAL,
      uom TEXT,
      unit_price REAL,
      total_amount REAL,
      currency TEXT,
      quote_date TEXT,
      expiry_date TEXT,
      notes TEXT,
      created_at TEXT,
      updated_at TEXT,
      FOREIGN KEY (brokerage_id) REFERENCES brokerages(id) ON DELETE SET NULL
    )
  ''';

  static const _createBookings = '''
    CREATE TABLE bookings (
      id TEXT PRIMARY KEY,
      brokerage_id TEXT,
      status TEXT NOT NULL,
      carrier TEXT,
      booking_number TEXT,
      mode_of_transportation TEXT,
      shipping_line TEXT,
      vessel_name TEXT,
      voyage_number TEXT,
      port_of_loading TEXT,
      port_of_discharge TEXT,
      pickup_terminal TEXT,
      delivery_terminal TEXT,
      etd TEXT,
      eta TEXT,
      notes TEXT,
      created_at TEXT,
      updated_at TEXT,
      FOREIGN KEY (brokerage_id) REFERENCES brokerages(id) ON DELETE SET NULL
    )
  ''';

  static const _createFreightRecords = '''
    CREATE TABLE freight_records (
      id TEXT PRIMARY KEY,
      brokerage_id TEXT,
      status TEXT NOT NULL,
      freight_type TEXT,
      carrier TEXT,
      freight_cost REAL,
      currency TEXT,
      weight REAL,
      number_of_containers INTEGER,
      tracking_number TEXT,
      origin TEXT,
      destination TEXT,
      pickup_date TEXT,
      delivery_date TEXT,
      notes TEXT,
      created_at TEXT,
      updated_at TEXT,
      FOREIGN KEY (brokerage_id) REFERENCES brokerages(id) ON DELETE SET NULL
    )
  ''';

  static const _createContainers = '''
    CREATE TABLE containers (
      id TEXT PRIMARY KEY,
      brokerage_id TEXT,
      container_number TEXT,
      container_type TEXT,
      status TEXT NOT NULL,
      tare_weight REAL,
      gross_weight REAL,
      net_weight REAL,
      seal_number TEXT,
      current_location TEXT,
      loading_date TEXT,
      delivery_date TEXT,
      notes TEXT,
      created_at TEXT,
      updated_at TEXT,
      FOREIGN KEY (brokerage_id) REFERENCES brokerages(id) ON DELETE SET NULL
    )
  ''';

  static const _createActivityLog = '''
    CREATE TABLE activity_log (
      id TEXT PRIMARY KEY,
      entity_type TEXT NOT NULL,
      entity_id TEXT NOT NULL,
      action TEXT NOT NULL,
      description TEXT,
      performed_by TEXT,
      timestamp TEXT NOT NULL
    )
  ''';

  // ── Generic Helpers ──────────────────────────────────────────────────────────

  Future<String> insert(String table, Map<String, dynamic> data) async {
    final db = await database;
    await db.insert(table, data, conflictAlgorithm: ConflictAlgorithm.replace);
    return data['id'] as String;
  }

  Future<void> update(String table, Map<String, dynamic> data) async {
    final db = await database;
    await db.update(table, data, where: 'id = ?', whereArgs: [data['id']]);
  }

  Future<void> delete(String table, String id) async {
    final db = await database;
    await db.delete(table, where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Map<String, dynamic>>> queryAll(String table,
      {String? orderBy}) async {
    final db = await database;
    return db.query(table, orderBy: orderBy ?? 'rowid DESC');
  }

  Future<Map<String, dynamic>?> queryById(String table, String id) async {
    final db = await database;
    final results = await db.query(table, where: 'id = ?', whereArgs: [id]);
    return results.isNotEmpty ? results.first : null;
  }

  Future<List<Map<String, dynamic>>> queryWhere(
    String table,
    String where,
    List<dynamic> whereArgs, {
    String? orderBy,
  }) async {
    final db = await database;
    return db.query(table,
        where: where, whereArgs: whereArgs, orderBy: orderBy);
  }
}
