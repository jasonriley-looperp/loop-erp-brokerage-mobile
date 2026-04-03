import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/freight.dart';

class FreightDetailScreen extends StatelessWidget {
  final Freight freight;
  const FreightDetailScreen({super.key, required this.freight});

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

  @override
  Widget build(BuildContext context) {
    final fr = freight;
    return Scaffold(
      appBar: AppBar(
        title: Text(fr.name, overflow: TextOverflow.ellipsis),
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
            _StatusBanner(label: fr.status.label, color: _statusColor),
            _Section(title: 'FREIGHT DETAILS', children: [
              _Field(label: 'Freight ID', value: fr.name),
              _Field(label: 'Brokerage', value: fr.brokerageId != null ? '#${fr.brokerageId}' : null),
              _Field(label: 'Status', value: fr.status.label),
              _Field(label: 'Carrier', value: fr.carrier),
              _Field(label: 'Type', value: fr.freightType),
              _Field(label: 'Tracking Number', value: fr.trackingNumber, isLast: true),
            ]),
            _Section(title: 'ROUTING', children: [
              _Field(label: 'Origin', value: fr.origin),
              _Field(label: 'Destination', value: fr.destination, isLast: true),
            ]),
            _Section(title: 'COST & WEIGHT', children: [
              _Field(
                label: 'Freight Cost',
                value: fr.freightCost != null ? '${fr.currency ?? '\$'}${_fmtNum(fr.freightCost!)}' : null,
                valueStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.primary),
              ),
              _Field(label: 'Weight', value: fr.weight != null ? '${_fmtNum(fr.weight!)} ${fr.weightUom ?? ''}' : null),
              _Field(label: 'No. of Containers', value: fr.numberOfContainers?.toString(), isLast: true),
            ]),
            _Section(title: 'SCHEDULE', children: [
              _Field(label: 'Pickup Date', value: _fmtDate(fr.pickupDate)),
              _Field(label: 'Delivery Date', value: _fmtDate(fr.deliveryDate), isLast: true),
            ]),
            if (fr.notes != null)
              _Section(title: 'NOTES', children: [
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Text(fr.notes!, style: const TextStyle(fontSize: 13)),
                ),
              ]),
            if (fr.status == FreightStatus.delivered) ...[
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: AppTheme.statusInProgress, foregroundColor: Colors.white, minimumSize: const Size(0, 44)),
                    icon: const Icon(Icons.receipt_outlined, size: 18),
                    label: const Text('Create Invoice'),
                    onPressed: () {},
                  ),
                ),
              ),
            ],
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
  final TextStyle? valueStyle;
  final bool isLast;
  const _Field({required this.label, this.value, this.valueStyle, this.isLast = false});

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
                  style: valueStyle ?? TextStyle(
                    fontSize: 13,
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
