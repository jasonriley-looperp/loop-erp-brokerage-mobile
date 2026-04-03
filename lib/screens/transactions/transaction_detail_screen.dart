import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/transaction.dart';

class TransactionDetailScreen extends StatelessWidget {
  final BrokerageTransaction transaction;
  const TransactionDetailScreen({super.key, required this.transaction});

  bool get _isSale => transaction.type == TransactionType.sale;

  Color get _statusColor {
    switch (transaction.status) {
      case TransactionStatus.pending:
        return AppTheme.textSecondary;
      case TransactionStatus.confirmed:
      case TransactionStatus.partiallyFulfilled:
        return AppTheme.statusOpen;
      case TransactionStatus.invoiced:
        return AppTheme.statusInProgress;
      case TransactionStatus.paid:
        return AppTheme.statusComplete;
      case TransactionStatus.cancelled:
        return AppTheme.statusCancelled;
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = transaction;
    return Scaffold(
      appBar: AppBar(
        title: Text(t.name, overflow: TextOverflow.ellipsis),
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
            _StatusBanner(label: t.status.label, color: _statusColor),
            _Section(title: 'TRANSACTION DETAILS', children: [
              _Field(label: 'Transaction ID', value: t.name),
              _Field(label: 'Type', value: _isSale ? 'Sale' : 'Purchase'),
              _Field(label: _isSale ? 'Customer' : 'Vendor', value: t.counterparty),
              _Field(label: 'Brokerage', value: t.brokerageId != null ? '#${t.brokerageId}' : null),
              _Field(label: 'Status', value: t.status.label),
              _Field(label: 'Transaction Date', value: _fmtDate(t.transactionDate), isLast: true),
            ]),
            _Section(title: 'LINE ITEM', children: [
              _Field(label: 'Material', value: t.material),
              _Field(label: 'Quantity', value: t.quantity != null ? '${_fmtNum(t.quantity!)} ${t.uom ?? ''}' : null),
              _Field(label: 'Unit Price', value: t.unitPrice != null ? '${t.currency ?? '\$'}${_fmtNum(t.unitPrice!)}' : null),
              _Field(
                label: 'Total Amount',
                value: t.totalAmount != null ? '${t.currency ?? '\$'}${_fmtNum(t.totalAmount!)}' : null,
                valueStyle: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: _isSale ? AppTheme.statusComplete : AppTheme.statusCancelled,
                ),
                isLast: true,
              ),
            ]),
            _Section(title: 'INVOICE', children: [
              _Field(label: 'Invoice No.', value: t.invoiceNo, isLast: true),
            ]),
            if (t.notes != null)
              _Section(title: 'NOTES', children: [
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Text(t.notes!, style: const TextStyle(fontSize: 13)),
                ),
              ]),
            if (t.status == TransactionStatus.confirmed || t.status == TransactionStatus.invoiced) ...[
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: t.status == TransactionStatus.confirmed ? AppTheme.statusInProgress : AppTheme.statusComplete,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(0, 44),
                    ),
                    icon: Icon(t.status == TransactionStatus.confirmed ? Icons.receipt_outlined : Icons.check_circle_outline, size: 18),
                    label: Text(t.status == TransactionStatus.confirmed ? 'Create Invoice' : 'Mark as Paid'),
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

  void _showActions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(leading: const Icon(Icons.copy_outlined), title: const Text('Duplicate'), onTap: () => Navigator.pop(context)),
            ListTile(leading: const Icon(Icons.picture_as_pdf_outlined), title: const Text('Export as PDF'), onTap: () => Navigator.pop(context)),
            ListTile(
              leading: const Icon(Icons.cancel_outlined, color: AppTheme.statusCancelled),
              title: const Text('Cancel Transaction', style: TextStyle(color: AppTheme.statusCancelled)),
              onTap: () => Navigator.pop(context),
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
