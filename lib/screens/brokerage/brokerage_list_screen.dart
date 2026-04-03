import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/brokerage.dart';
import 'brokerage_detail_screen.dart';

class BrokerageListScreen extends StatefulWidget {
  const BrokerageListScreen({super.key});

  @override
  State<BrokerageListScreen> createState() => _BrokerageListScreenState();
}

class _BrokerageListScreenState extends State<BrokerageListScreen> {
  String _searchQuery = '';
  BrokerageStatus? _filterStatus;
  BrokerageType? _filterType;

  final List<Brokerage> _brokerages = [
    Brokerage(id: '1685', name: 'RC Test', type: BrokerageType.supplierSourced, status: BrokerageStatus.open, customer: 'ABC Metals', subsidiary: 'Rilandt', exportLicenseNo: '1579', erd: DateTime(2025, 9, 30), departureDate: DateTime(2025, 9, 12), expectedDeliveryDate: DateTime(2025, 9, 30)),
    Brokerage(id: '1684', name: 'JR Testing E2E', type: BrokerageType.customerSourced, status: BrokerageStatus.inProgress, customer: 'ABC Metals', subsidiary: 'Rilandt', exportLicenseNo: '123tr54y53yu', erd: DateTime(2025, 9, 30), departureDate: DateTime(2025, 9, 20)),
    Brokerage(id: '1683', name: 'Brokerage TEST - JR3', type: BrokerageType.customerSourced, status: BrokerageStatus.inProgress, customer: 'ABC Metals', subsidiary: 'Rilandt', erd: DateTime(2025, 9, 5), departureDate: DateTime(2025, 9, 10)),
    Brokerage(id: '1682', name: 'Brokerage TEST - JR 2', type: BrokerageType.supplierSourced, status: BrokerageStatus.inProgress, customer: 'ABC Metals', subsidiary: 'Rilandt', erd: DateTime(2025, 9, 1), departureDate: DateTime(2025, 9, 6)),
    Brokerage(id: '1681', name: 'ABC Metals Brokerage 9', type: BrokerageType.customerSourced, status: BrokerageStatus.inProgress, customer: 'ABC Metals', subsidiary: 'Rilandt', erd: DateTime(2025, 8, 25), departureDate: DateTime(2025, 8, 25)),
    Brokerage(id: '1679', name: 'American Computers (August)', type: BrokerageType.supplierSourced, status: BrokerageStatus.inProgress, customer: 'ABC Metals', subsidiary: 'Rilandt', erd: DateTime(2025, 9, 1), departureDate: DateTime(2025, 8, 30)),
    Brokerage(id: '1678', name: 'ABC Metals Brokerage 8', type: BrokerageType.dropShip, status: BrokerageStatus.open, customer: 'ABC Metals', subsidiary: 'Rilandt', erd: DateTime(2025, 8, 25), departureDate: DateTime(2025, 8, 22)),
  ];

  List<Brokerage> get _filtered {
    return _brokerages.where((b) {
      final matchesSearch = _searchQuery.isEmpty || b.name.toLowerCase().contains(_searchQuery.toLowerCase()) || (b.customer?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false);
      final matchesStatus = _filterStatus == null || b.status == _filterStatus;
      final matchesType = _filterType == null || b.type == _filterType;
      return matchesSearch && matchesStatus && matchesType;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Brokerage'),
        actions: [
          IconButton(icon: const Icon(Icons.filter_list), onPressed: _showFilterSheet),
          IconButton(icon: const Icon(Icons.add), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          if (_filterStatus != null || _filterType != null) _buildActiveFilters(),
          Expanded(
            child: _filtered.isEmpty
                ? const Center(child: Text('No brokerages found', style: TextStyle(color: AppTheme.textSecondary)))
                : ListView.builder(
                    itemCount: _filtered.length,
                    itemBuilder: (context, index) => _BrokerageCard(brokerage: _filtered[index]),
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
          hintText: 'Search by name or customer...',
          prefixIcon: Icon(Icons.search, size: 20),
          isDense: true,
        ),
        onChanged: (v) => setState(() => _searchQuery = v),
      ),
    );
  }

  Widget _buildActiveFilters() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Row(
        children: [
          if (_filterStatus != null)
            _FilterChip(label: _filterStatus!.label, onRemove: () => setState(() => _filterStatus = null)),
          if (_filterType != null)
            _FilterChip(label: _filterType!.label, onRemove: () => setState(() => _filterType = null)),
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
              const Text('Filter Brokerages', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              const SizedBox(height: 16),
              const Text('Status', style: TextStyle(fontWeight: FontWeight.w500)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: BrokerageStatus.values.map((s) => ChoiceChip(
                  label: Text(s.label),
                  selected: _filterStatus == s,
                  onSelected: (v) {
                    setModalState(() => _filterStatus = v ? s : null);
                    setState(() {});
                  },
                )).toList(),
              ),
              const SizedBox(height: 16),
              const Text('Type', style: TextStyle(fontWeight: FontWeight.w500)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: BrokerageType.values.map((t) => ChoiceChip(
                  label: Text(t.label),
                  selected: _filterType == t,
                  onSelected: (v) {
                    setModalState(() => _filterType = v ? t : null);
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
      margin: const EdgeInsets.only(right: 8),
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

class _BrokerageCard extends StatelessWidget {
  final Brokerage brokerage;
  const _BrokerageCard({required this.brokerage});

  Color get _statusColor {
    switch (brokerage.status) {
      case BrokerageStatus.open:
        return AppTheme.statusOpen;
      case BrokerageStatus.inProgress:
        return AppTheme.statusInProgress;
      case BrokerageStatus.complete:
        return AppTheme.statusComplete;
      case BrokerageStatus.cancelled:
        return AppTheme.statusCancelled;
      case BrokerageStatus.onHold:
        return AppTheme.textSecondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => BrokerageDetailScreen(brokerage: brokerage))),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(brokerage.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                  ),
                  _StatusBadge(label: brokerage.status.label, color: _statusColor),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(Icons.business, size: 13, color: AppTheme.textSecondary),
                  const SizedBox(width: 4),
                  Text(brokerage.customer ?? '—', style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                  const SizedBox(width: 16),
                  const Icon(Icons.label_outline, size: 13, color: AppTheme.textSecondary),
                  const SizedBox(width: 4),
                  Text(brokerage.type.label, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                ],
              ),
              if (brokerage.departureDate != null || brokerage.erd != null) ...[
                const SizedBox(height: 6),
                Row(
                  children: [
                    if (brokerage.erd != null) ...[
                      const Icon(Icons.calendar_today, size: 12, color: AppTheme.textSecondary),
                      const SizedBox(width: 4),
                      Text('ERD: ${_fmt(brokerage.erd!)}', style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
                      const SizedBox(width: 16),
                    ],
                    if (brokerage.departureDate != null) ...[
                      const Icon(Icons.directions_boat, size: 12, color: AppTheme.textSecondary),
                      const SizedBox(width: 4),
                      Text('Dep: ${_fmt(brokerage.departureDate!)}', style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
                    ],
                  ],
                ),
              ],
              const SizedBox(height: 4),
              Text('#${brokerage.id}', style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
            ],
          ),
        ),
      ),
    );
  }

  String _fmt(DateTime d) => '${d.month}/${d.day}/${d.year}';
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
