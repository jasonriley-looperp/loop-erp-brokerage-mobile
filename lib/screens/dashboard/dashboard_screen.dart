import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Brokerage Dashboard'),
        actions: [
          IconButton(icon: const Icon(Icons.notifications_outlined), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SummaryRow(),
            const SizedBox(height: 8),
            _SectionHeader('Active Brokerages by Status'),
            _StatusBreakdown(),
            const SizedBox(height: 8),
            _SectionHeader('Recent Activity'),
            _RecentActivity(),
            const SizedBox(height: 8),
            _SectionHeader('Upcoming Deadlines'),
            _UpcomingDeadlines(),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _StatCard(label: 'Open', value: '12', color: AppTheme.statusOpen),
          const SizedBox(width: 10),
          _StatCard(label: 'In Progress', value: '28', color: AppTheme.statusInProgress),
          const SizedBox(width: 10),
          _StatCard(label: 'Complete', value: '145', color: AppTheme.statusComplete),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatCard({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Text(value, style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: color)),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(fontSize: 12, color: color, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
      child: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
    );
  }
}

class _StatusBreakdown extends StatelessWidget {
  final List<_StatusRow> rows = const [
    _StatusRow('Supplier-sourced', 15, AppTheme.primary),
    _StatusRow('Customer-sourced', 18, Color(0xFF7B1FA2)),
    _StatusRow('Drop Ship', 5, Color(0xFF00838F)),
    _StatusRow('Broker Buy/Sell', 2, Color(0xFFF57C00)),
  ];

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: rows.map((r) => _buildRow(r)).toList(),
        ),
      ),
    );
  }

  Widget _buildRow(_StatusRow row) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Container(width: 10, height: 10, decoration: BoxDecoration(color: row.color, shape: BoxShape.circle)),
          const SizedBox(width: 10),
          Expanded(child: Text(row.label, style: const TextStyle(fontSize: 13))),
          Text('${row.count}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
        ],
      ),
    );
  }
}

class _StatusRow {
  final String label;
  final int count;
  final Color color;
  const _StatusRow(this.label, this.count, this.color);
}

class _RecentActivity extends StatelessWidget {
  final List<Map<String, String>> items = const [
    {'title': 'ABC Metals Brokerage 9', 'subtitle': 'Status changed to In Progress', 'time': '2h ago'},
    {'title': 'American Computers (August)', 'subtitle': 'Documentation deadline today', 'time': '4h ago'},
    {'title': 'RC Test', 'subtitle': 'New quote created', 'time': '1d ago'},
    {'title': 'JR Testing E2E', 'subtitle': 'Customer approval received', 'time': '2d ago'},
  ];

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: items.map((item) => ListTile(
          dense: true,
          leading: const CircleAvatar(radius: 16, backgroundColor: AppTheme.primary, child: Icon(Icons.swap_horiz, color: Colors.white, size: 16)),
          title: Text(item['title']!, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
          subtitle: Text(item['subtitle']!, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
          trailing: Text(item['time']!, style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
        )).toList(),
      ),
    );
  }
}

class _UpcomingDeadlines extends StatelessWidget {
  final List<Map<String, String>> items = const [
    {'name': 'ABC Metals Brokerage 9', 'date': 'Apr 5', 'type': 'Documentation'},
    {'name': 'RC Test', 'date': 'Apr 7', 'type': 'Container Delivery'},
    {'name': 'Brokerage TEST - JR2', 'date': 'Apr 10', 'type': 'Departure'},
  ];

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: items.map((item) => ListTile(
          dense: true,
          leading: const Icon(Icons.calendar_today, size: 18, color: AppTheme.statusInProgress),
          title: Text(item['name']!, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
          subtitle: Text(item['type']!, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
          trailing: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: AppTheme.statusInProgress.withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
            child: Text(item['date']!, style: const TextStyle(fontSize: 12, color: AppTheme.statusInProgress, fontWeight: FontWeight.w600)),
          ),
        )).toList(),
      ),
    );
  }
}
