import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/quote.dart';
import 'quote_detail_screen.dart';

class QuotesScreen extends StatefulWidget {
  const QuotesScreen({super.key});

  @override
  State<QuotesScreen> createState() => _QuotesScreenState();
}

class _QuotesScreenState extends State<QuotesScreen> {
  String _searchQuery = '';
  QuoteStatus? _filterStatus;

  final List<Quote> _quotes = [
    Quote(id: 'Q-1041', name: 'Q-1041', status: QuoteStatus.sent, customer: 'ABC Metals', material: 'Non-Ferrous Goods', quantity: 500, uom: 'MT', unitPrice: 97, totalAmount: 48500, currency: '\$', quoteDate: DateTime(2025, 9, 1), expiryDate: DateTime(2025, 10, 1), brokerageId: '1684'),
    Quote(id: 'Q-1040', name: 'Q-1040', status: QuoteStatus.draft, customer: 'GHI Steels', material: 'Ferrous Scrap', quantity: 200, uom: 'MT', unitPrice: 110, totalAmount: 22000, currency: '\$', quoteDate: DateTime(2025, 8, 28)),
    Quote(id: 'Q-1039', name: 'Q-1039', status: QuoteStatus.accepted, customer: 'ABC Metals', material: 'Electronic Scrap', quantity: 120, uom: 'MT', unitPrice: 126.67, totalAmount: 15200, currency: '\$', quoteDate: DateTime(2025, 8, 15), expiryDate: DateTime(2025, 9, 15), brokerageId: '1683'),
    Quote(id: 'Q-1038', name: 'Q-1038', status: QuoteStatus.expired, customer: 'DEF Company', material: 'Aluminum', quantity: 250, uom: 'MT', unitPrice: 135, totalAmount: 33750, currency: '\$', quoteDate: DateTime(2025, 7, 1), expiryDate: DateTime(2025, 8, 1)),
    Quote(id: 'Q-1037', name: 'Q-1037', status: QuoteStatus.rejected, customer: 'JKL Trading', material: 'Copper Scrap', quantity: 80, uom: 'MT', unitPrice: 320, totalAmount: 25600, currency: '\$', quoteDate: DateTime(2025, 7, 20), expiryDate: DateTime(2025, 8, 20)),
  ];

  List<Quote> get _filtered {
    return _quotes.where((q) {
      final matchesSearch = _searchQuery.isEmpty ||
          q.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          (q.customer?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false) ||
          (q.material?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false);
      final matchesStatus = _filterStatus == null || q.status == _filterStatus;
      return matchesSearch && matchesStatus;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quotes'),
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
                ? const Center(child: Text('No quotes found', style: TextStyle(color: AppTheme.textSecondary)))
                : ListView.builder(
                    itemCount: _filtered.length,
                    itemBuilder: (context, i) => _QuoteCard(quote: _filtered[i]),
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
          hintText: 'Search by ID, customer, or material...',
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
              const Text('Filter Quotes', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              const SizedBox(height: 16),
              const Text('Status', style: TextStyle(fontWeight: FontWeight.w500)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: QuoteStatus.values.map((s) => ChoiceChip(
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

class _QuoteCard extends StatelessWidget {
  final Quote quote;
  const _QuoteCard({required this.quote});

  Color get _statusColor {
    switch (quote.status) {
      case QuoteStatus.draft:
        return AppTheme.textSecondary;
      case QuoteStatus.sent:
        return AppTheme.statusInProgress;
      case QuoteStatus.accepted:
        return AppTheme.statusComplete;
      case QuoteStatus.rejected:
        return AppTheme.statusCancelled;
      case QuoteStatus.expired:
        return AppTheme.statusCancelled;
    }
  }

  String _fmtNum(double n) => n.toStringAsFixed(n.truncateToDouble() == n ? 0 : 2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},');

  @override
  Widget build(BuildContext context) {
    final q = quote;
    final color = _statusColor;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => QuoteDetailScreen(quote: q))),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(child: Text(q.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14))),
                  _StatusBadge(label: q.status.label, color: color),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(Icons.business, size: 13, color: AppTheme.textSecondary),
                  const SizedBox(width: 4),
                  Text(q.customer ?? '—', style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                  const SizedBox(width: 16),
                  const Icon(Icons.category_outlined, size: 13, color: AppTheme.textSecondary),
                  const SizedBox(width: 4),
                  Expanded(child: Text(q.material ?? '—', style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary), overflow: TextOverflow.ellipsis)),
                ],
              ),
              if (q.totalAmount != null) ...[
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(
                      '${q.currency ?? '\$'}${_fmtNum(q.totalAmount!)}',
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.primary),
                    ),
                    if (q.quantity != null && q.uom != null) ...[
                      const SizedBox(width: 8),
                      Text('· ${_fmtNum(q.quantity!)} ${q.uom}', style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                    ],
                    const Spacer(),
                    if (q.expiryDate != null)
                      Text('Exp: ${q.expiryDate!.month}/${q.expiryDate!.day}/${q.expiryDate!.year}', style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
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
