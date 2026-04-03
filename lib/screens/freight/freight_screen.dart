import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/freight.dart';
import 'freight_detail_screen.dart';

class FreightScreen extends StatefulWidget {
  const FreightScreen({super.key});

  @override
  State<FreightScreen> createState() => _FreightScreenState();
}

class _FreightScreenState extends State<FreightScreen> {
  String _searchQuery = '';
  FreightStatus? _filterStatus;

  final List<Freight> _freights = [
    Freight(id: 'FR-881', name: 'FR-881', status: FreightStatus.booked, brokerageId: '1684', carrier: 'DEF Company', freightType: 'Vessel', origin: 'Houston, TX', destination: 'Rotterdam, NL', freightCost: 8200, currency: '\$', weight: 220500, weightUom: 'lbs', numberOfContainers: 6, pickupDate: DateTime(2025, 9, 18), deliveryDate: DateTime(2025, 10, 25), trackingNumber: 'MSC-8821044'),
    Freight(id: 'FR-880', name: 'FR-880', status: FreightStatus.inTransit, brokerageId: '1685', carrier: 'FastFreight LLC', freightType: 'Truck', origin: 'Dallas, TX', destination: 'Port of Houston', freightCost: 3400, currency: '\$', weight: 42000, weightUom: 'lbs', numberOfContainers: 1, pickupDate: DateTime(2025, 9, 10), deliveryDate: DateTime(2025, 9, 11), trackingNumber: 'FF-229910'),
    Freight(id: 'FR-879', name: 'FR-879', status: FreightStatus.invoiced, brokerageId: '1681', carrier: 'Ocean Lines Co.', freightType: 'Vessel', origin: 'New Orleans, LA', destination: 'Hamburg, DE', freightCost: 11500, currency: '\$', weight: 480000, weightUom: 'lbs', numberOfContainers: 12, pickupDate: DateTime(2025, 7, 22), deliveryDate: DateTime(2025, 9, 2), trackingNumber: 'OLC-330021'),
    Freight(id: 'FR-878', name: 'FR-878', status: FreightStatus.delivered, brokerageId: '1678', carrier: 'Pacific Carrier', freightType: 'Vessel', origin: 'Baltimore, MD', destination: 'Antwerp, BE', freightCost: 9800, currency: '\$', weight: 360000, weightUom: 'lbs', numberOfContainers: 9, pickupDate: DateTime(2025, 6, 15), deliveryDate: DateTime(2025, 8, 10)),
  ];

  List<Freight> get _filtered {
    return _freights.where((f) {
      final matchesSearch = _searchQuery.isEmpty ||
          f.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          (f.carrier?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false) ||
          (f.trackingNumber?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false);
      final matchesStatus = _filterStatus == null || f.status == _filterStatus;
      return matchesSearch && matchesStatus;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Freight'),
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
                ? const Center(child: Text('No freight records found', style: TextStyle(color: AppTheme.textSecondary)))
                : ListView.builder(
                    itemCount: _filtered.length,
                    itemBuilder: (context, i) => _FreightCard(freight: _filtered[i]),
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
          hintText: 'Search by ID, carrier, or tracking...',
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
              const Text('Filter Freight', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              const SizedBox(height: 16),
              const Text('Status', style: TextStyle(fontWeight: FontWeight.w500)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: FreightStatus.values.map((s) => ChoiceChip(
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

class _FreightCard extends StatelessWidget {
  final Freight freight;
  const _FreightCard({required this.freight});

  Color get _statusColor {
    switch (freight.status) {
      case FreightStatus.quoted:
        return AppTheme.textSecondary;
      case FreightStatus.booked:
        return AppTheme.statusOpen;
      case FreightStatus.inTransit:
        return AppTheme.statusInProgress;
      case FreightStatus.delivered:
        return AppTheme.statusComplete;
      case FreightStatus.invoiced:
        return AppTheme.statusInProgress;
    }
  }

  String _fmtNum(double n) => n.toStringAsFixed(n.truncateToDouble() == n ? 0 : 2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},');

  @override
  Widget build(BuildContext context) {
    final fr = freight;
    final color = _statusColor;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => FreightDetailScreen(freight: fr))),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const CircleAvatar(radius: 16, backgroundColor: Color(0xFF00838F), child: Icon(Icons.local_shipping, color: Colors.white, size: 16)),
                  const SizedBox(width: 10),
                  Expanded(child: Text(fr.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14))),
                  _StatusBadge(label: fr.status.label, color: color),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.business, size: 13, color: AppTheme.textSecondary),
                  const SizedBox(width: 4),
                  Text(fr.carrier ?? '—', style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                  const Text(' · ', style: TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                  Text(fr.freightType ?? '—', style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                  if (fr.freightCost != null) ...[
                    const Spacer(),
                    Text('${fr.currency ?? '\$'}${_fmtNum(fr.freightCost!)}', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppTheme.primary)),
                  ],
                ],
              ),
              if (fr.origin != null || fr.destination != null) ...[
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.arrow_right_alt, size: 16, color: AppTheme.textSecondary),
                    const SizedBox(width: 4),
                    Text('${fr.origin ?? '?'} → ${fr.destination ?? '?'}', style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
                    if (fr.numberOfContainers != null) ...[
                      const Spacer(),
                      Text('${fr.numberOfContainers} ctrs', style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
                    ],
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
