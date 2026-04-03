import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/booking.dart';
import 'booking_detail_screen.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  String _searchQuery = '';
  BookingStatus? _filterStatus;

  final List<Booking> _bookings = [
    Booking(id: 'BK-441', name: 'BK-441', status: BookingStatus.confirmed, brokerageId: '1684', carrier: 'Ocean Freight Inc.', bookingNumber: 'OFIBN-44100', modeOfTransportation: 'Vessel', shippingLine: 'Maersk', vesselName: 'The Mighty Crab', voyageNumber: '123455', portOfLoading: 'Port of Houston', portOfDischarge: 'Port of Rotterdam', pickupTerminal: 'Barbours Cut', deliveryTerminal: 'Delta II', etd: DateTime(2025, 9, 20), eta: DateTime(2025, 10, 25)),
    Booking(id: 'BK-440', name: 'BK-440', status: BookingStatus.inTransit, brokerageId: '1685', carrier: 'FastSea Logistics', bookingNumber: 'FSL-88021', modeOfTransportation: 'Vessel', shippingLine: 'MSC', vesselName: 'Ocean Star', voyageNumber: '98821', portOfLoading: 'Port of Baltimore', portOfDischarge: 'Port of Antwerp', etd: DateTime(2025, 9, 12), eta: DateTime(2025, 10, 18)),
    Booking(id: 'BK-439', name: 'BK-439', status: BookingStatus.delivered, brokerageId: '1681', carrier: 'Pacific Shipping Co.', bookingNumber: 'PSC-77001', modeOfTransportation: 'Vessel', shippingLine: 'CMA CGM', vesselName: 'Pacific Glory', voyageNumber: '77543', portOfLoading: 'Port of New Orleans', portOfDischarge: 'Port of Hamburg', etd: DateTime(2025, 7, 25), eta: DateTime(2025, 9, 5)),
    Booking(id: 'BK-438', name: 'BK-438', status: BookingStatus.pending, brokerageId: '1683', carrier: 'Global Lines', bookingNumber: 'GL-55210', modeOfTransportation: 'Vessel', vesselName: 'Atlantic Pride', voyageNumber: '55210', portOfLoading: 'Port of Charleston', portOfDischarge: 'Port of Bremerhaven', etd: DateTime(2025, 10, 5), eta: DateTime(2025, 11, 10)),
  ];

  List<Booking> get _filtered {
    return _bookings.where((b) {
      final matchesSearch = _searchQuery.isEmpty ||
          b.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          (b.vesselName?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false) ||
          (b.bookingNumber?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false);
      final matchesStatus = _filterStatus == null || b.status == _filterStatus;
      return matchesSearch && matchesStatus;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Booking'),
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
                ? const Center(child: Text('No bookings found', style: TextStyle(color: AppTheme.textSecondary)))
                : ListView.builder(
                    itemCount: _filtered.length,
                    itemBuilder: (context, i) => _BookingCard(booking: _filtered[i]),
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
          hintText: 'Search by ID, vessel, or booking number...',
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
              const Text('Filter Bookings', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              const SizedBox(height: 16),
              const Text('Status', style: TextStyle(fontWeight: FontWeight.w500)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: BookingStatus.values.map((s) => ChoiceChip(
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

class _BookingCard extends StatelessWidget {
  final Booking booking;
  const _BookingCard({required this.booking});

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
    final color = _statusColor;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => BookingDetailScreen(booking: bk))),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const CircleAvatar(radius: 16, backgroundColor: AppTheme.primary, child: Icon(Icons.directions_boat, color: Colors.white, size: 16)),
                  const SizedBox(width: 10),
                  Expanded(child: Text(bk.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14))),
                  _StatusBadge(label: bk.status.label, color: color),
                ],
              ),
              const SizedBox(height: 8),
              if (bk.vesselName != null)
                Row(
                  children: [
                    const Icon(Icons.sailing_outlined, size: 13, color: AppTheme.textSecondary),
                    const SizedBox(width: 4),
                    Text(bk.vesselName!, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                    if (bk.voyageNumber != null) ...[
                      const Text(' · ', style: TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                      Text('Voyage ${bk.voyageNumber}', style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                    ],
                  ],
                ),
              const SizedBox(height: 4),
              Row(
                children: [
                  if (bk.etd != null) ...[
                    const Icon(Icons.flight_takeoff, size: 13, color: AppTheme.textSecondary),
                    const SizedBox(width: 4),
                    Text('ETD: ${bk.etd!.month}/${bk.etd!.day}/${bk.etd!.year}', style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
                    const SizedBox(width: 16),
                  ],
                  if (bk.eta != null) ...[
                    const Icon(Icons.flight_land, size: 13, color: AppTheme.textSecondary),
                    const SizedBox(width: 4),
                    Text('ETA: ${bk.eta!.month}/${bk.eta!.day}/${bk.eta!.year}', style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
                  ],
                ],
              ),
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
