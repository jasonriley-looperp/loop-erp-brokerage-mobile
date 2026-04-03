import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/transaction.dart';
import '../transactions/transaction_detail_screen.dart';

class PurchasesScreen extends StatefulWidget {
  const PurchasesScreen({super.key});

  @override
  State<PurchasesScreen> createState() => _PurchasesScreenState();
}

class _PurchasesScreenState extends State<PurchasesScreen> {
  String _searchQuery = '';
  TransactionStatus? _filterStatus;

  final List<BrokerageTransaction> _purchases = [
    BrokerageTransaction(id: 'PO-3301', name: 'PO-3301', type: TransactionType.purchase, status: TransactionStatus.confirmed, brokerageId: '1681', counterparty: 'GHI Steels', material: 'Non-Ferrous Goods', quantity: 500, uom: 'MT', unitPrice: 77, totalAmount: 38500, currency: '\$', transactionDate: DateTime(2025, 8, 18)),
    BrokerageTransaction(id: 'PO-3300', name: 'PO-3300', type: TransactionType.purchase, status: TransactionStatus.invoiced, brokerageId: '1682', counterparty: 'Rilandt Enterprises', material: 'Aluminum Scrap', quantity: 210, uom: 'MT', unitPrice: 100, totalAmount: 21000, currency: '\$', transactionDate: DateTime(2025, 9, 1), invoiceNo: 'PINV-0881'),
    BrokerageTransaction(id: 'PO-3299', name: 'PO-3299', type: TransactionType.purchase, status: TransactionStatus.paid, brokerageId: '1678', counterparty: 'DEF Company', material: 'Ferrous Goods', quantity: 400, uom: 'MT', unitPrice: 110.5, totalAmount: 44200, currency: '\$', transactionDate: DateTime(2025, 8, 5), invoiceNo: 'PINV-0852'),
    BrokerageTransaction(id: 'PO-3298', name: 'PO-3298', type: TransactionType.purchase, status: TransactionStatus.pending, brokerageId: '1685', counterparty: 'ABC Metals Supplier', material: 'Electronic Scrap', quantity: 95, uom: 'MT', unitPrice: 115, totalAmount: 10925, currency: '\$', transactionDate: DateTime(2025, 9, 8)),
  ];

  List<BrokerageTransaction> get _filtered {
    return _purchases.where((t) {
      final matchesSearch = _searchQuery.isEmpty ||
          t.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          (t.counterparty?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false) ||
          (t.material?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false);
      final matchesStatus = _filterStatus == null || t.status == _filterStatus;
      return matchesSearch && matchesStatus;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Purchases'),
        actions: [
          IconButton(icon: const Icon(Icons.filter_list), onPressed: _showFilterSheet),
          IconButton(icon: const Icon(Icons.add), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          if (_filterStatus != null) _buildActiveFilter(),
          Expanded(
            child: _filtered.isEmpty
                ? const Center(child: Text('No purchase orders found', style: TextStyle(color: AppTheme.textSecondary)))
                : ListView.builder(
                    itemCount: _filtered.length,
                    itemBuilder: (context, i) => _PurchaseCard(transaction: _filtered[i]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: TextField(
        decoration: const InputDecoration(
          hintText: 'Search by ID, vendor, or material...',
          prefixIcon: Icon(Icons.search, size: 20),
          isDense: true,
        ),
        onChanged: (v) => setState(() => _searchQuery = v),
      ),
    );
  }

  Widget _buildActiveFilter() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Row(
        children: [
          _FilterChip(label: _filterStatus!.label, onRemove: () => setState(() => _filterStatus = null)),
        ],
      ),
    );
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Filter Purchases', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              const SizedBox(height: 16),
              const Text('Status', style: TextStyle(fontWeight: FontWeight.w500)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: TransactionStatus.values.map((s) => ChoiceChip(
                  label: Text(s.label),
                  selected: _filterStatus == s,
                  onSelected: (v) {
                    setModalState(() => _filterStatus = v ? s : null);
                    setState(() {});
                  },
                )).toList(),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primary, foregroundColor: Colors.white),
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Apply'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final VoidCallback onRemove;
  const _FilterChip({required this.label, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppTheme.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.primary.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: AppTheme.primary)),
          const SizedBox(width: 4),
          GestureDetector(onTap: onRemove, child: const Icon(Icons.close, size: 14, color: AppTheme.primary)),
        ],
      ),
    );
  }
}

class _PurchaseCard extends StatelessWidget {
  final BrokerageTransaction transaction;
  const _PurchaseCard({required this.transaction});

  Color get _statusColor {
    switch (transaction.status) {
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

  String _fmtNum(double n) => n.toStringAsFixed(n.truncateToDouble() == n ? 0 : 2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},');

  @override
  Widget build(BuildContext context) {
    final t = transaction;
    final color = _statusColor;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TransactionDetailScreen(transaction: t))),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(child: Text(t.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14))),
                  _StatusBadge(label: t.status.label, color: color),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(Icons.store_outlined, size: 13, color: AppTheme.textSecondary),
                  const SizedBox(width: 4),
                  Text(t.counterparty ?? '—', style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                  const SizedBox(width: 16),
                  const Icon(Icons.category_outlined, size: 13, color: AppTheme.textSecondary),
                  const SizedBox(width: 4),
                  Expanded(child: Text(t.material ?? '—', style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary), overflow: TextOverflow.ellipsis)),
                ],
              ),
              if (t.totalAmount != null) ...[
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(
                      '${t.currency ?? '\$'}${_fmtNum(t.totalAmount!)}',
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.statusCancelled),
                    ),
                    if (t.quantity != null && t.uom != null) ...[
                      const SizedBox(width: 8),
                      Text('· ${_fmtNum(t.quantity!)} ${t.uom}', style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                    ],
                    const Spacer(),
                    if (t.invoiceNo != null)
                      Text(t.invoiceNo!, style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String label;
  final Color color;
  const _StatusBadge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withOpacity(0.4)),
      ),
      child: Text(label, style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w600)),
    );
  }
}
