import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/booking.dart';

class BookingDetailScreen extends StatelessWidget {
  final Booking booking;
  const BookingDetailScreen({super.key, required this.booking});

  Color get _statusColor {
    switch (booking.status) {
      case BookingStatus.pending:
        return AppTheme.textSecondary;
      case BookingStatus.confirmed:
        return AppTheme.statusOpen;
      case BookingStatus.inTransit:
        return AppTheme.statusInProgress;
      case BookingStatus.delivered:
        return AppTheme.statusComplete;
      case BookingStatus.cancelled:
        return AppTheme.statusCancelled;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bk = booking;
    return Scaffold(
      appBar: AppBar(
        title: Text(bk.name, overflow: TextOverflow.ellipsis),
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
            _StatusBanner(label: bk.status.label, color: _statusColor),
            _Section(title: 'BOOKING DETAILS', children: [
              _Field(label: 'Booking ID', value: bk.name),
              _Field(label: 'Booking Number', value: bk.bookingNumber),
              _Field(label: 'Status', value: bk.status.label),
              _Field(label: 'Carrier', value: bk.carrier, isLast: true),
            ]),
            _Section(title: 'ATTACHED DEALS', children: [
              ListTile(
                leading: const Icon(Icons.swap_horiz, color: AppTheme.primary),
                title: const Text('Brokerage Deals', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                subtitle: const Text('Tap to view deals using this booking', style: TextStyle(fontSize: 12)),
                trailing: const Icon(Icons.chevron_right, size: 18),
                onTap: () {},
              ),
            ]),
            _Section(title: 'VESSEL & VOYAGE', children: [
              _Field(label: 'Mode of Transportation', value: bk.modeOfTransportation),
              _Field(label: 'Shipping Line', value: bk.shippingLine),
              _Field(label: 'Vessel Name', value: bk.vesselName),
              _Field(label: 'Voyage Number', value: bk.voyageNumber, isLast: true),
            ]),
            _Section(title: 'ROUTING', children: [
              _Field(label: 'Port of Loading', value: bk.portOfLoading),
              _Field(label: 'Port of Discharge', value: bk.portOfDischarge),
              _Field(label: 'Pickup Terminal', value: bk.pickupTerminal),
              _Field(label: 'Delivery Terminal', value: bk.deliveryTerminal, isLast: true),
            ]),
            _Section(title: 'SCHEDULE', children: [
              _Field(label: 'ETD', value: _fmtDate(bk.etd)),
              _Field(label: 'ETA', value: _fmtDate(bk.eta), isLast: true),
            ]),
            if (bk.notes != null)
              _Section(title: 'NOTES', children: [
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Text(bk.notes!, style: const TextStyle(fontSize: 13)),
                ),
              ]),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: OutlinedButton.icon(
                icon: const Icon(Icons.inventory_2_outlined, size: 18),
                label: const Text('View Containers'),
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _fmtDate(DateTime? d) => d == null ? '—' : '${d.month}/${d.day}/${d.year}';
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
                width: 160,
                child: Text(label, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
              ),
              Expanded(
                child: Text(
                  value ?? '—',
                  style: TextStyle(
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
