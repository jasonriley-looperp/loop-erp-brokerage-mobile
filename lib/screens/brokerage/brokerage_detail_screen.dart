import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/brokerage.dart';
import '../../models/transaction.dart';
import '../transactions/transaction_detail_screen.dart';

class BrokerageDetailScreen extends StatefulWidget {
  final Brokerage brokerage;
  const BrokerageDetailScreen({super.key, required this.brokerage});

  @override
  State<BrokerageDetailScreen> createState() => _BrokerageDetailScreenState();
}

class _BrokerageDetailScreenState extends State<BrokerageDetailScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 7, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final b = widget.brokerage;
    return Scaffold(
      appBar: AppBar(
        title: Text(b.name, overflow: TextOverflow.ellipsis),
        actions: [
          IconButton(icon: const Icon(Icons.edit_outlined), onPressed: () {}),
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          indicatorColor: Colors.white,
          tabAlignment: TabAlignment.start,
          tabs: const [
            Tab(text: 'Overview'),
            Tab(text: 'Dates'),
            Tab(text: 'Logistics'),
            Tab(text: 'Materials'),
            Tab(text: 'Transactions'),
            Tab(text: 'Documents'),
            Tab(text: 'Activity'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _OverviewTab(brokerage: b),
          _DatesTab(brokerage: b),
          _LogisticsTab(brokerage: b),
          _MaterialsTab(brokerage: b),
          _TransactionsTab(brokerage: b),
          _DocumentsTab(brokerage: b),
          _ActivityTab(brokerage: b),
        ],
      ),
    );
  }
}

// ── Shared Widgets ──────────────────────────────────────────────────────────

class _Section extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const _Section({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppTheme.primary, letterSpacing: 0.3)),
        ),
        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Column(children: children),
          ),
        ),
      ],
    );
  }
}

class _Field extends StatelessWidget {
  final String label;
  final String? value;
  final bool isLast;
  const _Field({required this.label, this.value, this.isLast = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 140,
                child: Text(label, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
              ),
              Expanded(
                child: Text(
                  value ?? '—',
                  style: TextStyle(fontSize: 13, fontWeight: value != null ? FontWeight.w500 : FontWeight.normal, color: value != null ? AppTheme.textPrimary : AppTheme.textSecondary),
                  textAlign: TextAlign.right,
                ),
              ),
            ],
          ),
        ),
        if (!isLast) const Divider(height: 1, indent: 14, endIndent: 14),
      ],
    );
  }
}

class _BoolField extends StatelessWidget {
  final String label;
  final bool value;
  final bool isLast;
  const _BoolField({required this.label, required this.value, this.isLast = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            children: [
              Expanded(child: Text(label, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary))),
              Icon(value ? Icons.check_circle : Icons.cancel_outlined, size: 18, color: value ? AppTheme.statusComplete : AppTheme.textSecondary),
            ],
          ),
        ),
        if (!isLast) const Divider(height: 1, indent: 14, endIndent: 14),
      ],
    );
  }
}

String _fmtDate(DateTime? d) => d == null ? '—' : '${d.month}/${d.day}/${d.year}';

// ── Tabs ────────────────────────────────────────────────────────────────────

class _OverviewTab extends StatelessWidget {
  final Brokerage brokerage;
  const _OverviewTab({required this.brokerage});

  @override
  Widget build(BuildContext context) {
    final b = brokerage;
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Section(title: 'PRIMARY INFORMATION', children: [
            _Field(label: 'Brokerage ID', value: '#${b.id}'),
            _Field(label: 'Brokerage Type', value: b.type.label),
            _Field(label: 'Status', value: b.status.label),
            _Field(label: 'Customer', value: b.customer),
            _Field(label: 'Consignee', value: b.consignee),
            _Field(label: 'Subsidiary', value: b.subsidiary),
            _Field(label: 'Sales Contract No.', value: b.salesContractNo),
            _Field(label: 'Sales Order No.', value: b.salesOrderNo),
            _Field(label: 'Customer Ref No.', value: b.customerReferenceNo),
            _Field(label: 'Export License No.', value: b.exportLicenseNo),
            _Field(label: 'LC Number', value: b.lcNumber),
            _Field(label: 'Customs Broker', value: b.customsBroker),
            _Field(label: 'Customs Contact', value: b.customsContactInfo, isLast: true),
          ]),
          _Section(title: 'FLAGS', children: [
            _BoolField(label: 'Domestic Brokerage', value: b.domesticBrokerage),
            _BoolField(label: 'Export Brokerage', value: b.exportBrokerage),
            _BoolField(label: 'LC Required', value: b.lcRequired),
            _BoolField(label: 'Customer Approval', value: b.customerApproval),
            _BoolField(label: 'Final Delivery Confirmation', value: b.finalDeliveryConfirmation, isLast: true),
          ]),
          if (b.brokerageNotes != null)
            _Section(title: 'NOTES', children: [
              Padding(
                padding: const EdgeInsets.all(14),
                child: Text(b.brokerageNotes!, style: const TextStyle(fontSize: 13)),
              ),
            ]),
        ],
      ),
    );
  }
}

class _DatesTab extends StatelessWidget {
  final Brokerage brokerage;
  const _DatesTab({required this.brokerage});

  @override
  Widget build(BuildContext context) {
    final b = brokerage;
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 24),
      child: _Section(title: 'IMPORTANT DATES', children: [
        _Field(label: 'Brokerage Ticket Date', value: _fmtDate(b.brokerageTicketDate)),
        _Field(label: 'Confirmation Date', value: _fmtDate(b.confirmationDate)),
        _Field(label: 'ERD', value: _fmtDate(b.erd)),
        _Field(label: 'Cutoff Date', value: _fmtDate(b.cutoffDate)),
        _Field(label: 'Departure Date', value: _fmtDate(b.departureDate)),
        _Field(label: 'Arrival Date', value: _fmtDate(b.arrivalDate)),
        _Field(label: 'Exp. Delivery Date', value: _fmtDate(b.expectedDeliveryDate)),
        _Field(label: 'Container Delivery', value: _fmtDate(b.containerDelivery)),
        _Field(label: 'Documentation Deadline', value: _fmtDate(b.documentationDeadline), isLast: true),
      ]),
    );
  }
}

class _LogisticsTab extends StatelessWidget {
  final Brokerage brokerage;
  const _LogisticsTab({required this.brokerage});

  @override
  Widget build(BuildContext context) {
    final b = brokerage;
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Section(title: 'CLASSIFICATION', children: [
            _Field(label: 'Location', value: b.location),
            _Field(label: 'Brokerage Manager', value: b.brokerageManager),
            _Field(label: 'Agent', value: b.agent, isLast: true),
          ]),
          _Section(title: 'BOOKING & LOGISTICS', children: [
            _Field(label: 'Exporter / Shipper', value: b.exporterShipper),
            _Field(label: 'Priority Level', value: b.shipmentPriorityLevel),
            _Field(label: 'Mode of Transportation', value: b.modeOfTransportation),
            _Field(label: 'Shipping Line', value: b.shippingLine),
            _Field(label: 'Vessel Name', value: b.vesselName),
            _Field(label: 'Voyage Number', value: b.voyageNumber),
            _Field(label: 'Pickup Terminal', value: b.pickupTerminal),
            _Field(label: 'Port of Delivery', value: b.portOfDelivery),
            _Field(label: 'Delivery Terminal', value: b.deliveryTerminal),
            _Field(label: 'Destination Country', value: b.destinationCountry),
            _Field(label: 'Total Freight', value: b.totalBrokerageFreight != null ? '\$${b.totalBrokerageFreight!.toStringAsFixed(2)}' : null, isLast: true),
          ]),
          _Section(title: 'TERMS & CONDITIONS', children: [
            _Field(label: 'Incoterms', value: b.incoterms),
            _Field(label: 'Payment Terms', value: b.paymentTerms),
            _Field(label: 'Primary Currency', value: b.primaryCurrency),
            _Field(label: 'Exchange Rate', value: b.exchangeRate?.toString()),
            _Field(label: 'Invoice Group', value: b.invoiceGroup, isLast: true),
          ]),
        ],
      ),
    );
  }
}

class _MaterialsTab extends StatelessWidget {
  final Brokerage brokerage;
  const _MaterialsTab({required this.brokerage});

  @override
  Widget build(BuildContext context) {
    final b = brokerage;
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Section(title: 'MATERIAL DETAILS', children: [
            _Field(label: 'Goods', value: b.goods),
            _Field(label: 'Sourced From', value: b.sourcedFrom),
            _Field(label: 'HS / Schedule B Codes', value: b.hsScheduleBCodes),
            _Field(label: 'Sales UOM', value: b.salesUom),
            _Field(label: 'Max Container Weight', value: b.maxContainerWeight != null ? '${b.maxContainerWeight} lbs' : null),
            _Field(label: 'Avg Container Weight', value: b.avgContainerWeight != null ? '${b.avgContainerWeight} lbs' : null),
            _Field(label: 'Approx. Containers', value: b.approxContainers?.toString(), isLast: true),
          ]),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primary, foregroundColor: Colors.white),
              icon: const Icon(Icons.list_alt, size: 18),
              label: const Text('View Item List'),
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }
}

class _TransactionsTab extends StatelessWidget {
  final Brokerage brokerage;
  const _TransactionsTab({required this.brokerage});

  // Sample transactions keyed by brokerage id
  static final Map<String, List<BrokerageTransaction>> _data = {
    '1684': [
      BrokerageTransaction(id: 'SO-2209', name: 'SO-2209', type: TransactionType.sale, status: TransactionStatus.confirmed, brokerageId: '1684', counterparty: 'ABC Metals', material: 'Non-Ferrous Goods', quantity: 200, uom: 'MT', unitPrice: 92, totalAmount: 18400, currency: '\$', transactionDate: DateTime(2025, 9, 5)),
      BrokerageTransaction(id: 'PO-3301', name: 'PO-3301', type: TransactionType.purchase, status: TransactionStatus.confirmed, brokerageId: '1684', counterparty: 'GHI Steels', material: 'Non-Ferrous Goods', quantity: 200, uom: 'MT', unitPrice: 77, totalAmount: 15400, currency: '\$', transactionDate: DateTime(2025, 9, 5)),
    ],
    '1685': [
      BrokerageTransaction(id: 'SO-2207', name: 'SO-2207', type: TransactionType.sale, status: TransactionStatus.pending, brokerageId: '1685', counterparty: 'DEF Company', material: 'Electronic Scrap', quantity: 100, uom: 'MT', unitPrice: 140, totalAmount: 14000, currency: '\$', transactionDate: DateTime(2025, 9, 10)),
      BrokerageTransaction(id: 'PO-3298', name: 'PO-3298', type: TransactionType.purchase, status: TransactionStatus.pending, brokerageId: '1685', counterparty: 'ABC Metals Supplier', material: 'Electronic Scrap', quantity: 95, uom: 'MT', unitPrice: 115, totalAmount: 10925, currency: '\$', transactionDate: DateTime(2025, 9, 8)),
    ],
    '1681': [
      BrokerageTransaction(id: 'SO-2210', name: 'SO-2210', type: TransactionType.sale, status: TransactionStatus.invoiced, brokerageId: '1681', counterparty: 'ABC Metals', material: 'Non-Ferrous Goods', quantity: 520, uom: 'MT', unitPrice: 100, totalAmount: 52000, currency: '\$', transactionDate: DateTime(2025, 8, 20), invoiceNo: 'INV-5521'),
      BrokerageTransaction(id: 'PO-3301', name: 'PO-3301', type: TransactionType.purchase, status: TransactionStatus.confirmed, brokerageId: '1681', counterparty: 'GHI Steels', material: 'Non-Ferrous Goods', quantity: 500, uom: 'MT', unitPrice: 77, totalAmount: 38500, currency: '\$', transactionDate: DateTime(2025, 8, 18)),
    ],
    '1678': [
      BrokerageTransaction(id: 'SO-2208', name: 'SO-2208', type: TransactionType.sale, status: TransactionStatus.paid, brokerageId: '1678', counterparty: 'ABC Metals', material: 'Aluminum', quantity: 250, uom: 'MT', unitPrice: 119, totalAmount: 29750, currency: '\$', transactionDate: DateTime(2025, 8, 10), invoiceNo: 'INV-5488'),
      BrokerageTransaction(id: 'PO-3299', name: 'PO-3299', type: TransactionType.purchase, status: TransactionStatus.paid, brokerageId: '1678', counterparty: 'DEF Company', material: 'Aluminum', quantity: 250, uom: 'MT', unitPrice: 88, totalAmount: 22000, currency: '\$', transactionDate: DateTime(2025, 8, 5), invoiceNo: 'PINV-0852'),
    ],
  };

  List<BrokerageTransaction> get _transactions => _data[brokerage.id] ?? [];

  String _fmtNum(double n) => n.toStringAsFixed(n.truncateToDouble() == n ? 0 : 2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},');

  @override
  Widget build(BuildContext context) {
    final txns = _transactions;

    if (txns.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.receipt_long_outlined, size: 48, color: AppTheme.textSecondary),
            const SizedBox(height: 12),
            const Text('No transactions yet', style: TextStyle(color: AppTheme.textSecondary)),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primary, foregroundColor: Colors.white),
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Create Transaction'),
              onPressed: () {},
            ),
          ],
        ),
      );
    }

    // Summary banner
    final sales = txns.where((t) => t.type == TransactionType.sale);
    final purchases = txns.where((t) => t.type == TransactionType.purchase);
    final totalSales = sales.fold<double>(0, (sum, t) => sum + (t.totalAmount ?? 0));
    final totalPurchases = purchases.fold<double>(0, (sum, t) => sum + (t.totalAmount ?? 0));
    final margin = totalSales - totalPurchases;

    return Column(
      children: [
        // Summary strip
        Container(
          color: AppTheme.primary.withOpacity(0.05),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              _SummaryChip(label: 'Sales', value: '\$${_fmtNum(totalSales)}', color: AppTheme.statusComplete),
              const SizedBox(width: 16),
              _SummaryChip(label: 'Purchases', value: '\$${_fmtNum(totalPurchases)}', color: AppTheme.statusCancelled),
              const SizedBox(width: 16),
              _SummaryChip(label: 'Margin', value: '\$${_fmtNum(margin)}', color: margin >= 0 ? AppTheme.primary : AppTheme.statusCancelled),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.only(bottom: 24),
            itemCount: txns.length,
            itemBuilder: (context, i) {
              final t = txns[i];
              final isSale = t.type == TransactionType.sale;
              final statusColor = _txStatusColor(t.status);
              return Card(
                child: InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TransactionDetailScreen(transaction: t))),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 18,
                          backgroundColor: (isSale ? AppTheme.statusComplete : AppTheme.statusCancelled).withOpacity(0.1),
                          child: Icon(
                            isSale ? Icons.trending_up : Icons.trending_down,
                            size: 18,
                            color: isSale ? AppTheme.statusComplete : AppTheme.statusCancelled,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(t.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                              const SizedBox(height: 2),
                              Text(
                                '${t.counterparty ?? '—'} · ${t.material ?? '—'}',
                                style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            if (t.totalAmount != null)
                              Text(
                                '${isSale ? '+' : '-'}\$${_fmtNum(t.totalAmount!)}',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: isSale ? AppTheme.statusComplete : AppTheme.statusCancelled,
                                ),
                              ),
                            const SizedBox(height: 2),
                            _TxStatusBadge(label: t.status.label, color: statusColor),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: AppTheme.statusComplete, foregroundColor: Colors.white),
                  icon: const Icon(Icons.trending_up, size: 16),
                  label: const Text('Add Sale', style: TextStyle(fontSize: 13)),
                  onPressed: () {},
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: AppTheme.statusCancelled, foregroundColor: Colors.white),
                  icon: const Icon(Icons.trending_down, size: 16),
                  label: const Text('Add Purchase', style: TextStyle(fontSize: 13)),
                  onPressed: () {},
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Color _txStatusColor(TransactionStatus s) {
    switch (s) {
      case TransactionStatus.pending:
        return AppTheme.textSecondary;
      case TransactionStatus.confirmed:
      case TransactionStatus.partiallyFulfilled:
        return AppTheme.statusOpen;
      case TransactionStatus.invoiced:
        return AppTheme.statusInProgress;
      case TransactionStatus.paid:
        return AppTheme.statusComplete;
      case TransactionStatus.cancelled:
        return AppTheme.statusCancelled;
    }
  }
}

class _SummaryChip extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _SummaryChip({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 10, color: AppTheme.textSecondary, fontWeight: FontWeight.w500)),
        Text(value, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: color)),
      ],
    );
  }
}

class _TxStatusBadge extends StatelessWidget {
  final String label;
  final Color color;
  const _TxStatusBadge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(label, style: TextStyle(fontSize: 10, color: color, fontWeight: FontWeight.w600)),
    );
  }
}

class _DocumentsTab extends StatelessWidget {
  final Brokerage brokerage;
  const _DocumentsTab({required this.brokerage});

  @override
  Widget build(BuildContext context) {
    final b = brokerage;
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Section(title: 'DOCUMENTATION STATUS', children: [
            _BoolField(label: 'Certificate of Origin', value: b.certificateOfOrigin),
            _Field(label: 'Documentation Status', value: b.documentationStatus, isLast: true),
          ]),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: OutlinedButton.icon(
              icon: const Icon(Icons.upload_file, size: 18),
              label: const Text('Upload Document'),
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivityTab extends StatelessWidget {
  final Brokerage brokerage;
  const _ActivityTab({required this.brokerage});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        ListTile(
          leading: CircleAvatar(radius: 16, backgroundColor: AppTheme.primary, child: Icon(Icons.person, color: Colors.white, size: 16)),
          title: Text('Customer approval received', style: TextStyle(fontSize: 13)),
          subtitle: Text('Jason Riley · 2d ago', style: TextStyle(fontSize: 11)),
        ),
        Divider(height: 1),
        ListTile(
          leading: CircleAvatar(radius: 16, backgroundColor: AppTheme.statusInProgress, child: Icon(Icons.edit, color: Colors.white, size: 16)),
          title: Text('Status updated to In Progress', style: TextStyle(fontSize: 13)),
          subtitle: Text('Jason Riley · 3d ago', style: TextStyle(fontSize: 11)),
        ),
        Divider(height: 1),
        ListTile(
          leading: CircleAvatar(radius: 16, backgroundColor: AppTheme.statusComplete, child: Icon(Icons.add, color: Colors.white, size: 16)),
          title: Text('Brokerage created', style: TextStyle(fontSize: 13)),
          subtitle: Text('Jason Riley · 5d ago', style: TextStyle(fontSize: 11)),
        ),
      ],
    );
  }
}
