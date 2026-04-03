import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/quote.dart';

class QuoteDetailScreen extends StatelessWidget {
  final Quote quote;
  const QuoteDetailScreen({super.key, required this.quote});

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

  @override
  Widget build(BuildContext context) {
    final q = quote;
    return Scaffold(
      appBar: AppBar(
        title: Text(q.name, overflow: TextOverflow.ellipsis),
        actions: [
          IconButton(icon: const Icon(Icons.edit_outlined), onPressed: () {}),
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () => _showActions(context)),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _StatusBanner(label: q.status.label, color: _statusColor),
            _Section(title: 'QUOTE DETAILS', children: [
              _Field(label: 'Quote ID', value: q.name),
              _Field(label: 'Customer', value: q.customer),
              _Field(label: 'Brokerage', value: q.brokerageId != null ? '#${q.brokerageId}' : null),
              _Field(label: 'Status', value: q.status.label),
              _Field(label: 'Quote Date', value: _fmtDate(q.quoteDate)),
              _Field(label: 'Expiry Date', value: _fmtDate(q.expiryDate), isLast: true),
            ]),
            _Section(title: 'PRICING', children: [
              _Field(label: 'Material', value: q.material),
              _Field(label: 'Quantity', value: q.quantity != null ? '${_fmtNum(q.quantity!)} ${q.uom ?? ''}' : null),
              _Field(label: 'Unit Price', value: q.unitPrice != null ? '${q.currency ?? '\$'}${_fmtNum(q.unitPrice!)}' : null),
              _Field(
                label: 'Total Amount',
                value: q.totalAmount != null ? '${q.currency ?? '\$'}${_fmtNum(q.totalAmount!)}' : null,
                valueStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppTheme.primary),
                isLast: true,
              ),
            ]),
            if (q.notes != null)
              _Section(title: 'NOTES', children: [
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Text(q.notes!, style: const TextStyle(fontSize: 13, color: AppTheme.textPrimary)),
                ),
              ]),
            const SizedBox(height: 16),
            if (q.status == QuoteStatus.draft || q.status == QuoteStatus.sent)
              _ActionRow(
                children: [
                  if (q.status == QuoteStatus.draft)
                    _ActionButton(label: 'Send Quote', icon: Icons.send, color: AppTheme.primary, onTap: () {}),
                  if (q.status == QuoteStatus.sent) ...[
                    _ActionButton(label: 'Accept', icon: Icons.check_circle_outline, color: AppTheme.statusComplete, onTap: () {}),
                    _ActionButton(label: 'Reject', icon: Icons.cancel_outlined, color: AppTheme.statusCancelled, onTap: () {}),
                  ],
                ],
              ),
          ],
        ),
      ),
    );
  }

  void _showActions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(leading: const Icon(Icons.copy_outlined), title: const Text('Duplicate Quote'), onTap: () => Navigator.pop(context)),
            ListTile(leading: const Icon(Icons.picture_as_pdf_outlined), title: const Text('Export as PDF'), onTap: () => Navigator.pop(context)),
            ListTile(leading: const Icon(Icons.delete_outline, color: AppTheme.statusCancelled), title: const Text('Delete', style: TextStyle(color: AppTheme.statusCancelled)), onTap: () => Navigator.pop(context)),
          ],
        ),
      ),
    );
  }

  String _fmtDate(DateTime? d) => d == null ? '—' : '${d.month}/${d.day}/${d.year}';
  String _fmtNum(double n) => n.toStringAsFixed(n.truncateToDouble() == n ? 0 : 2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},');
}

// ── Shared Widgets ────────────────────────────────────────────────────────────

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
                width: 140,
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

class _ActionRow extends StatelessWidget {
  final List<Widget> children;
  const _ActionRow({required this.children});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: children.map((c) => Expanded(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: c))).toList(),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  const _ActionButton({required this.label, required this.icon, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(backgroundColor: color, foregroundColor: Colors.white, minimumSize: const Size(0, 44)),
      icon: Icon(icon, size: 18),
      label: Text(label, style: const TextStyle(fontSize: 13)),
      onPressed: onTap,
    );
  }
}
