import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/container.dart';

class ContainerDetailScreen extends StatelessWidget {
  final BrokerageContainer container;
  const ContainerDetailScreen({super.key, required this.container});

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

  @override
  Widget build(BuildContext context) {
    final c = container;
    return Scaffold(
      appBar: AppBar(
        title: Text(c.containerNumber, overflow: TextOverflow.ellipsis, style: const TextStyle(fontFamily: 'monospace', fontSize: 16)),
        actions: [
          IconButton(icon: const Icon(Icons.edit_outlined), onPressed: () {}),
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _StatusBanner(label: c.status.label, color: _statusColor),
            _Section(title: 'CONTAINER DETAILS', children: [
              _Field(label: 'Container Number', value: c.containerNumber, mono: true),
              _Field(label: 'Container Type', value: c.containerType),
              _Field(label: 'Seal Number', value: c.sealNumber),
              _Field(label: 'Status', value: c.status.label),
              _Field(label: 'Brokerage', value: c.brokerageId != null ? '#${c.brokerageId}' : null),
              _Field(label: 'Booking', value: c.bookingId, isLast: true),
            ]),
            _Section(title: 'WEIGHT', children: [
              _Field(label: 'Tare Weight', value: c.tareWeight != null ? '${_fmtNum(c.tareWeight!)} ${c.weightUom ?? ''}' : null),
              _Field(label: 'Gross Weight', value: c.grossWeight != null ? '${_fmtNum(c.grossWeight!)} ${c.weightUom ?? ''}' : null),
              _Field(label: 'Net Weight', value: c.netWeight != null ? '${_fmtNum(c.netWeight!)} ${c.weightUom ?? ''}' : null, isLast: true),
            ]),
            _Section(title: 'TRACKING', children: [
              _Field(label: 'Current Location', value: c.currentLocation),
              _Field(label: 'Loading Date', value: _fmtDate(c.loadingDate)),
              _Field(label: 'Delivery Date', value: _fmtDate(c.deliveryDate), isLast: true),
            ]),
            if (c.notes != null)
              _Section(title: 'NOTES', children: [
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Text(c.notes!, style: const TextStyle(fontSize: 13)),
                ),
              ]),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.location_on_outlined, size: 18),
                      label: const Text('Track Location'),
                      onPressed: () {},
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.directions_boat_outlined, size: 18),
                      label: const Text('View Booking'),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _fmtDate(DateTime? d) => d == null ? '—' : '${d.month}/${d.day}/${d.year}';
  String _fmtNum(double n) => n.toStringAsFixed(n.truncateToDouble() == n ? 0 : 2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},');
}

class _StatusBanner extends StatelessWidget {
  final String label;
  final Color color;
  const _StatusBanner({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: color.withOpacity(0.08),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
          const SizedBox(width: 8),
          Text(label, style: TextStyle(color: color, fontWeight: FontWeight.w600, fontSize: 13)),
        ],
      ),
    );
  }
}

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
          child: Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppTheme.primary, letterSpacing: 0.4)),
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
  final bool mono;
  final bool isLast;
  const _Field({required this.label, this.value, this.mono = false, this.isLast = false});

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
                width: 150,
                child: Text(label, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
              ),
              Expanded(
                child: Text(
                  value ?? '—',
                  style: TextStyle(
                    fontSize: 13,
                    fontFamily: mono ? 'monospace' : null,
                    fontWeight: value != null ? FontWeight.w500 : FontWeight.normal,
                    color: value != null ? AppTheme.textPrimary : AppTheme.textSecondary,
                  ),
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
