import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/container.dart';
import 'container_detail_screen.dart';

class ContainerScreen extends StatefulWidget {
  const ContainerScreen({super.key});

  @override
  State<ContainerScreen> createState() => _ContainerScreenState();
}

class _ContainerScreenState extends State<ContainerScreen> {
  String _searchQuery = '';
  ContainerStatus? _filterStatus;

  final List<BrokerageContainer> _containers = [
    BrokerageContainer(id: 'C-001', containerNumber: 'MSCU1234567', status: ContainerStatus.inTransit, brokerageId: '1684', bookingId: 'BK-441', containerType: '40ft HC', tareWeight: 4200, grossWeight: 42700, netWeight: 38500, weightUom: 'lbs', sealNumber: 'SL-998812', currentLocation: 'Atlantic Ocean', loadingDate: DateTime(2025, 9, 18)),
    BrokerageContainer(id: 'C-002', containerNumber: 'TCKU8821043', status: ContainerStatus.atPort, brokerageId: '1685', bookingId: 'BK-440', containerType: '20ft', tareWeight: 2200, grossWeight: 23200, netWeight: 21000, weightUom: 'lbs', sealNumber: 'SL-774410', currentLocation: 'Port of Houston', loadingDate: DateTime(2025, 9, 10)),
    BrokerageContainer(id: 'C-003', containerNumber: 'OOLU4490021', status: ContainerStatus.delivered, brokerageId: '1681', bookingId: 'BK-439', containerType: '40ft', tareWeight: 3800, grossWeight: 44000, netWeight: 40200, weightUom: 'lbs', sealNumber: 'SL-551203', currentLocation: 'Hamburg Warehouse', loadingDate: DateTime(2025, 7, 22), deliveryDate: DateTime(2025, 9, 5)),
    BrokerageContainer(id: 'C-004', containerNumber: 'CMAU7731002', status: ContainerStatus.loading, brokerageId: '1683', bookingId: 'BK-438', containerType: '40ft HC', sealNumber: 'SL-112298', currentLocation: 'Charleston Terminal', loadingDate: DateTime(2025, 10, 3)),
    BrokerageContainer(id: 'C-005', containerNumber: 'HLCU5520093', status: ContainerStatus.loaded, brokerageId: '1682', bookingId: 'BK-438', containerType: '40ft HC', tareWeight: 4200, grossWeight: 43000, netWeight: 38800, weightUom: 'lbs', sealNumber: 'SL-884411', currentLocation: 'Charleston Terminal', loadingDate: DateTime(2025, 10, 4)),
  ];

  List<BrokerageContainer> get _filtered {
    return _containers.where((c) {
      final matchesSearch = _searchQuery.isEmpty ||
          c.containerNumber.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          (c.sealNumber?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false) ||
          (c.brokerageId?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false);
      final matchesStatus = _filterStatus == null || c.status == _filterStatus;
      return matchesSearch && matchesStatus;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Containers'),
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
                ? const Center(child: Text('No containers found', style: TextStyle(color: AppTheme.textSecondary)))
                : ListView.builder(
                    itemCount: _filtered.length,
                    itemBuilder: (context, i) => _ContainerCard(container: _filtered[i]),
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
          hintText: 'Search by container number or seal...',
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
              const Text('Filter Containers', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              const SizedBox(height: 16),
              const Text('Status', style: TextStyle(fontWeight: FontWeight.w500)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: ContainerStatus.values.map((s) => ChoiceChip(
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

class _ContainerCard extends StatelessWidget {
  final BrokerageContainer container;
  const _ContainerCard({required this.container});

  Color get _statusColor {
    switch (container.status) {
      case ContainerStatus.empty:
        return AppTheme.textSecondary;
      case ContainerStatus.loading:
        return AppTheme.statusInProgress;
      case ContainerStatus.loaded:
        return AppTheme.statusOpen;
      case ContainerStatus.inTransit:
        return AppTheme.statusInProgress;
      case ContainerStatus.atPort:
        return const Color(0xFF7B1FA2);
      case ContainerStatus.delivered:
        return AppTheme.statusComplete;
    }
  }

  String _fmtNum(double n) => n.toStringAsFixed(n.truncateToDouble() == n ? 0 : 2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},');

  @override
  Widget build(BuildContext context) {
    final c = container;
    final color = _statusColor;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ContainerDetailScreen(container: c))),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const CircleAvatar(radius: 16, backgroundColor: Color(0xFF7B1FA2), child: Icon(Icons.inventory_2, color: Colors.white, size: 16)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(c.containerNumber, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13, fontFamily: 'monospace')),
                  ),
                  _StatusBadge(label: c.status.label, color: color),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  if (c.containerType != null) ...[
                    const Icon(Icons.category_outlined, size: 13, color: AppTheme.textSecondary),
                    const SizedBox(width: 4),
                    Text(c.containerType!, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                    const SizedBox(width: 16),
                  ],
                  if (c.grossWeight != null) ...[
                    const Icon(Icons.scale_outlined, size: 13, color: AppTheme.textSecondary),
                    const SizedBox(width: 4),
                    Text('${_fmtNum(c.grossWeight!)} ${c.weightUom ?? ''}', style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                  ],
                ],
              ),
              if (c.currentLocation != null) ...[
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined, size: 13, color: AppTheme.textSecondary),
                    const SizedBox(width: 4),
                    Text(c.currentLocation!, style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
                    if (c.brokerageId != null) ...[
                      const Spacer(),
                      Text('#${c.brokerageId}', style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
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
