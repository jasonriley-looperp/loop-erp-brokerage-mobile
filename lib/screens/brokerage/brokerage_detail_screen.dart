import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../theme/app_theme.dart';
import '../../models/brokerage.dart';
import '../../models/logistics_line.dart';
import '../../models/container_detail.dart';
import '../../models/brokerage_document.dart';
import '../../models/transaction.dart';
import '../../providers/app_providers.dart';
import '../transactions/transaction_detail_screen.dart';

class BrokerageDetailScreen extends ConsumerStatefulWidget {
  final Brokerage brokerage;
  const BrokerageDetailScreen({super.key, required this.brokerage});
  @override
  ConsumerState<BrokerageDetailScreen> createState() => _BrokerageDetailScreenState();
}

class _BrokerageDetailScreenState extends ConsumerState<BrokerageDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 8, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final b = widget.brokerage;
    return Scaffold(
      appBar: AppBar(
        title: Text(b.name, overflow: TextOverflow.ellipsis),
        actions: [
          IconButton(icon: const Icon(Icons.edit_outlined), onPressed: () {}),
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          indicatorColor: Colors.white,
          tabAlignment: TabAlignment.start,
          tabs: const [
            Tab(text: 'Overview'),
            Tab(text: 'Dates'),
            Tab(text: 'Logistics'),
            Tab(text: 'Containers'),
            Tab(text: 'Booking'),
            Tab(text: 'Transactions'),
            Tab(text: 'Documents'),
            Tab(text: 'Activity'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _OverviewTab(brokerage: b),
          _DatesTab(brokerage: b),
          _LogisticsTab(brokerage: b),
          _ContainersTab(brokerage: b),
          _BookingTab(brokerage: b),
          _TransactionsTab(brokerage: b),
          _DocumentsTab(brokerage: b),
          _ActivityTab(brokerage: b),
        ],
      ),
    );
  }
}

// ── Shared Widgets ────────────────────────────────────────────────────────────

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
          child: Text(title,
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.primary,
                  letterSpacing: 0.3)),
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
                width: 140,
                child: Text(label,
                    style: const TextStyle(
                        fontSize: 12, color: AppTheme.textSecondary)),
              ),
              Expanded(
                child: Text(
                  value ?? '—',
                  style: TextStyle(
                      fontSize: 13,
                      fontWeight:
                          value != null ? FontWeight.w500 : FontWeight.normal,
                      color: value != null
                          ? AppTheme.textPrimary
                          : AppTheme.textSecondary),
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

class _BoolField extends StatelessWidget {
  final String label;
  final bool value;
  final bool isLast;
  const _BoolField(
      {required this.label, required this.value, this.isLast = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            children: [
              Expanded(
                  child: Text(label,
                      style: const TextStyle(
                          fontSize: 12, color: AppTheme.textSecondary))),
              Icon(value ? Icons.check_circle : Icons.cancel_outlined,
                  size: 18,
                  color: value
                      ? AppTheme.statusComplete
                      : AppTheme.textSecondary),
            ],
          ),
        ),
        if (!isLast) const Divider(height: 1, indent: 14, endIndent: 14),
      ],
    );
  }
}

String _fmtDate(DateTime? d) =>
    d == null ? '—' : '${d.month}/${d.day}/${d.year}';

String _fmtCurrency(double? v) {
  if (v == null) return '—';
  final n = v.abs();
  String s;
  if (n >= 1000000) {
    s = '\$${(n / 1000000).toStringAsFixed(2)}M';
  } else if (n >= 1000) {
    s = '\$${(n / 1000).toStringAsFixed(1)}K';
  } else {
    s = '\$${n.toStringAsFixed(2)}';
  }
  return v < 0 ? '-$s' : s;
}

IconData _motIcon(ModeOfTransport? mot) {
  switch (mot) {
    case ModeOfTransport.truck:
      return Icons.local_shipping;
    case ModeOfTransport.vessel:
      return Icons.directions_boat;
    case ModeOfTransport.rail:
      return Icons.train;
    case ModeOfTransport.air:
      return Icons.flight;
    case ModeOfTransport.multiModal:
      return Icons.swap_horiz;
    case null:
      return Icons.help_outline;
  }
}

// ── _ProfitRow ────────────────────────────────────────────────────────────────

class _ProfitRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;
  final Color? valueColor;
  const _ProfitRow(
      {required this.label,
      required this.value,
      this.isBold = false,
      this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      child: Row(children: [
        Expanded(
            child: Text(label,
                style: TextStyle(
                    fontSize: 12,
                    color: isBold ? AppTheme.textPrimary : AppTheme.textSecondary,
                    fontWeight:
                        isBold ? FontWeight.w600 : FontWeight.normal))),
        Text(value,
            style: TextStyle(
                fontSize: 13,
                fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
                color: valueColor ?? AppTheme.textPrimary)),
      ]),
    );
  }
}

// ── Summary chips and TX badge (shared with TransactionsTab) ──────────────────

class _SummaryChip extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _SummaryChip(
      {required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 10,
                color: AppTheme.textSecondary,
                fontWeight: FontWeight.w500)),
        Text(value,
            style: TextStyle(
                fontSize: 13, fontWeight: FontWeight.w700, color: color)),
      ],
    );
  }
}

class _TxStatusBadge extends StatelessWidget {
  final String label;
  final Color color;
  const _TxStatusBadge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(label,
          style: TextStyle(
              fontSize: 10, color: color, fontWeight: FontWeight.w600)),
    );
  }
}

// ── Overview Tab ─────────────────────────────────────────────────────────────

class _OverviewTab extends StatelessWidget {
  final Brokerage brokerage;
  const _OverviewTab({required this.brokerage});

  @override
  Widget build(BuildContext context) {
    final b = brokerage;
    final estMargin =
        b.salesEstimated != null ? b.marginEstimated : null;
    final actMargin = b.revenueActual != null ? b.marginActual : null;

    // Status banner color
    Color statusColor;
    switch (b.status) {
      case BrokerageStatus.open:
        statusColor = AppTheme.statusOpen;
        break;
      case BrokerageStatus.inProgress:
        statusColor = AppTheme.statusInProgress;
        break;
      case BrokerageStatus.complete:
        statusColor = AppTheme.statusComplete;
        break;
      case BrokerageStatus.cancelled:
        statusColor = AppTheme.statusCancelled;
        break;
      case BrokerageStatus.onHold:
        statusColor = AppTheme.textSecondary;
        break;
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Status banner
          Container(
            width: double.infinity,
            color: statusColor.withOpacity(0.08),
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                        color: statusColor, shape: BoxShape.circle)),
                const SizedBox(width: 8),
                Text(b.status.label,
                    style: TextStyle(
                        color: statusColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 13)),
              ],
            ),
          ),
          // Estimated P&L
          _Section(title: 'PROFIT — ESTIMATED', children: [
            _ProfitRow(
                label: 'Sales (SO\'s)',
                value: _fmtCurrency(b.salesEstimated)),
            _ProfitRow(
                label: 'Purchases (PO\'s)',
                value: _fmtCurrency(b.purchasesEstimated)),
            _ProfitRow(
                label: 'Freight',
                value: _fmtCurrency(
                    b.freightEstimated ?? b.totalBrokerageFreight)),
            const Divider(height: 1, indent: 14, endIndent: 14),
            _ProfitRow(
              label: 'Margin (Est.)',
              value: _fmtCurrency(estMargin),
              isBold: true,
              valueColor: estMargin != null
                  ? (estMargin >= 0 ? Colors.green.shade700 : AppTheme.statusCancelled)
                  : null,
            ),
            _ProfitRow(
              label: 'Margin %',
              value: b.salesEstimated != null
                  ? '${b.marginPctEstimated.toStringAsFixed(2)}%'
                  : '—',
            ),
          ]),
          // Actual P&L
          _Section(title: 'PROFIT — ACTUAL', children: [
            _ProfitRow(
                label: 'Revenue (Invoices)',
                value: _fmtCurrency(b.revenueActual)),
            _ProfitRow(
                label: 'COGS (Bills)',
                value: _fmtCurrency(b.cogsActual)),
            _ProfitRow(
                label: 'Freight Bills',
                value: _fmtCurrency(b.freightBillsActual)),
            _ProfitRow(
                label: 'Freight Invoices',
                value: _fmtCurrency(b.freightInvoicesActual)),
            const Divider(height: 1, indent: 14, endIndent: 14),
            _ProfitRow(
              label: 'Margin (Actual)',
              value: _fmtCurrency(actMargin),
              isBold: true,
            ),
            _ProfitRow(
              label: 'Margin %',
              value: b.revenueActual != null
                  ? '${b.marginPctActual.toStringAsFixed(2)}%'
                  : '—',
            ),
          ]),
          // Primary Information
          _Section(title: 'PRIMARY INFORMATION', children: [
            _Field(label: 'Customer', value: b.customer),
            _Field(label: 'Consignee', value: b.consignee),
            _Field(label: 'Subsidiary', value: b.subsidiary),
            _Field(label: 'Manager', value: b.brokerageManager),
            _Field(label: 'Agent', value: b.agent),
            _Field(label: 'Location', value: b.location),
            _Field(label: 'Sales Contract No.', value: b.salesContractNo),
            _Field(label: 'Sales Order No.', value: b.salesOrderNo),
            _Field(
                label: 'Customer Ref No.',
                value: b.customerReferenceNo,
                isLast: true),
          ]),
          // Flags
          _Section(title: 'FLAGS', children: [
            _BoolField(
                label: 'Domestic Brokerage', value: b.domesticBrokerage),
            _BoolField(
                label: 'Export Brokerage', value: b.exportBrokerage),
            _BoolField(label: 'LC Required', value: b.lcRequired),
            _BoolField(
                label: 'Customer Approval', value: b.customerApproval),
            _BoolField(
                label: 'Final Delivery Confirmation',
                value: b.finalDeliveryConfirmation,
                isLast: true),
          ]),
          if (b.lcRequired)
            _Section(title: 'LETTER OF CREDIT', children: [
              _Field(label: 'LC Number', value: b.lcNumber),
              _Field(label: 'Customs Broker', value: b.customsBroker),
              _Field(
                  label: 'Customs Contact',
                  value: b.customsContactInfo,
                  isLast: true),
            ]),
          if (b.exportBrokerage)
            _Section(title: 'EXPORT', children: [
              _Field(
                  label: 'Export License No.',
                  value: b.exportLicenseNo,
                  isLast: true),
            ]),
          if (b.brokerageNotes != null)
            _Section(title: 'NOTES', children: [
              Padding(
                padding: const EdgeInsets.all(14),
                child: Text(b.brokerageNotes!,
                    style: const TextStyle(fontSize: 13)),
              ),
            ]),
        ],
      ),
    );
  }
}

// ── Dates Tab ─────────────────────────────────────────────────────────────────

class _DatesTab extends StatelessWidget {
  final Brokerage brokerage;
  const _DatesTab({required this.brokerage});

  @override
  Widget build(BuildContext context) {
    final b = brokerage;
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 24),
      child: _Section(title: 'IMPORTANT DATES', children: [
        _Field(
            label: 'Brokerage Ticket Date',
            value: _fmtDate(b.brokerageTicketDate)),
        _Field(
            label: 'Confirmation Date',
            value: _fmtDate(b.confirmationDate)),
        _Field(label: 'ERD', value: _fmtDate(b.erd)),
        _Field(label: 'Cutoff Date', value: _fmtDate(b.cutoffDate)),
        _Field(
            label: 'Departure Date', value: _fmtDate(b.departureDate)),
        _Field(label: 'Arrival Date', value: _fmtDate(b.arrivalDate)),
        _Field(
            label: 'Exp. Delivery Date',
            value: _fmtDate(b.expectedDeliveryDate)),
        _Field(
            label: 'Container Delivery',
            value: _fmtDate(b.containerDelivery)),
        _Field(
            label: 'Documentation Deadline',
            value: _fmtDate(b.documentationDeadline),
            isLast: true),
      ]),
    );
  }
}

// ── Logistics Tab ─────────────────────────────────────────────────────────────

class _LogisticsTab extends ConsumerWidget {
  final Brokerage brokerage;
  const _LogisticsTab({required this.brokerage});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final b = brokerage;
    final linesAsync = ref.watch(logisticsLinesProvider(b.id));
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Section(title: 'CLASSIFICATION', children: [
            _Field(label: 'Location', value: b.location),
            _Field(label: 'Brokerage Manager', value: b.brokerageManager),
            _Field(label: 'Agent', value: b.agent, isLast: true),
          ]),
          _Section(title: 'TERMS & CONDITIONS', children: [
            _Field(label: 'Incoterms', value: b.incoterms),
            _Field(label: 'Payment Terms', value: b.paymentTerms),
            _Field(label: 'Primary Currency', value: b.primaryCurrency),
            _Field(
                label: 'Exchange Rate',
                value: b.exchangeRate?.toString()),
            _Field(
                label: 'Invoice Group',
                value: b.invoiceGroup,
                isLast: true),
          ]),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text('FREIGHT LINES',
                style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.primary,
                    letterSpacing: 0.3)),
          ),
          linesAsync.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(24),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, s) => Padding(
              padding: const EdgeInsets.all(16),
              child: Text('Error loading freight lines: $e',
                  style:
                      const TextStyle(color: AppTheme.statusCancelled)),
            ),
            data: (lines) {
              if (lines.isEmpty) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        const Icon(Icons.local_shipping_outlined,
                            color: AppTheme.textSecondary),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Text('No freight lines added',
                              style: TextStyle(
                                  color: AppTheme.textSecondary,
                                  fontSize: 13)),
                        ),
                        TextButton(
                            onPressed: () {},
                            child: const Text('Add Line')),
                      ],
                    ),
                  ),
                );
              }
              return Column(
                children: [
                  ...lines.map((line) => _LogisticsLineCard(line: line)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.add, size: 16),
                      label: const Text('Add Line'),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _LogisticsLineCard extends StatelessWidget {
  final LogisticsLine line;
  const _LogisticsLineCard({required this.line});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Icon(_motIcon(line.mot),
                color: AppTheme.primary, size: 22),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(line.vendorFreightCompany ?? '—',
                      style: const TextStyle(
                          fontWeight: FontWeight.w600, fontSize: 13)),
                  Text(
                      '${line.freightRateBy.label} · ${line.mot?.label ?? "—"}',
                      style: const TextStyle(
                          fontSize: 12,
                          color: AppTheme.textSecondary)),
                ],
              ),
            ),
            const Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                    '\$${line.rate?.toStringAsFixed(0) ?? "—"}',
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 13)),
                Text(line.uom ?? '',
                    style: const TextStyle(
                        fontSize: 11,
                        color: AppTheme.textSecondary)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ── Containers Tab ────────────────────────────────────────────────────────────

class _ContainersTab extends ConsumerWidget {
  final Brokerage brokerage;
  const _ContainersTab({required this.brokerage});

  Color _statusColor(ContainerDetailStatus? s) {
    switch (s) {
      case ContainerDetailStatus.empty:
      case ContainerDetailStatus.loading:
        return AppTheme.textSecondary;
      case ContainerDetailStatus.loaded:
        return AppTheme.statusOpen;
      case ContainerDetailStatus.inTransit:
        return AppTheme.statusInProgress;
      case ContainerDetailStatus.atPort:
      case ContainerDetailStatus.customsClearance:
        return Colors.orange;
      case ContainerDetailStatus.delivered:
      case ContainerDetailStatus.completed:
        return AppTheme.statusComplete;
      case null:
        return AppTheme.textSecondary;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final containersAsync =
        ref.watch(containerDetailsProvider(brokerage.id));
    return containersAsync.when(
      loading: () =>
          const Center(child: CircularProgressIndicator()),
      error: (e, s) => Center(
          child: Text('Error: $e',
              style:
                  const TextStyle(color: AppTheme.statusCancelled))),
      data: (containers) {
        if (containers.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.inventory_2_outlined,
                    size: 48, color: AppTheme.textSecondary),
                const SizedBox(height: 12),
                const Text('No containers added',
                    style:
                        TextStyle(color: AppTheme.textSecondary)),
                const SizedBox(height: 16),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primary,
                      foregroundColor: Colors.white),
                  onPressed: () {},
                  child: const Text('Add Container'),
                ),
              ],
            ),
          );
        }
        return ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            ...containers
                .map((c) => _ContainerCard(
                    container: c,
                    statusColor: _statusColor(c.containerStatus))),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    foregroundColor: Colors.white),
                onPressed: () {},
                child: const Text('Add Container'),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ContainerCard extends StatelessWidget {
  final ContainerDetail container;
  final Color statusColor;
  const _ContainerCard(
      {required this.container, required this.statusColor});

  @override
  Widget build(BuildContext context) {
    final c = container;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(c.containerDetailNumber ?? '—',
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 13)),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                      c.containerStatus?.label ?? '—',
                      style: TextStyle(
                          fontSize: 11,
                          color: statusColor,
                          fontWeight: FontWeight.w600)),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Text(c.typeAndSize?.label ?? '—',
                    style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.textSecondary)),
                if (c.salesOrderNumber != null) ...[
                  const SizedBox(width: 8),
                  Text('SO# ${c.salesOrderNumber}',
                      style: const TextStyle(
                          fontSize: 12,
                          color: AppTheme.textSecondary)),
                ],
                if (c.purchaseOrderNumber != null) ...[
                  const SizedBox(width: 8),
                  Text('PO# ${c.purchaseOrderNumber}',
                      style: const TextStyle(
                          fontSize: 12,
                          color: AppTheme.textSecondary)),
                ],
              ],
            ),
            const SizedBox(height: 4),
            Text(
                'Tare: ${c.containerTareWeight ?? "—"}lbs · Net: ${c.containerNetWeight ?? "—"}lbs',
                style: const TextStyle(
                    fontSize: 11,
                    color: AppTheme.textSecondary)),
          ],
        ),
      ),
    );
  }
}

// ── Booking Tab ───────────────────────────────────────────────────────────────

class _BookingTab extends StatelessWidget {
  final Brokerage brokerage;
  const _BookingTab({required this.brokerage});

  @override
  Widget build(BuildContext context) {
    final b = brokerage;
    if (b.bookingId == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.directions_boat_outlined,
                  size: 48, color: AppTheme.textSecondary),
              const SizedBox(height: 12),
              const Text('No booking attached',
                  style: TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w500)),
              const SizedBox(height: 8),
              const Text(
                'A booking can be created independently and attached to this deal.',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 13, color: AppTheme.textSecondary),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  OutlinedButton(
                      onPressed: () {},
                      child: const Text('Attach Existing')),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primary,
                        foregroundColor: Colors.white),
                    onPressed: () {},
                    child: const Text('Create Booking'),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Card(
        child: ListTile(
          leading: const Icon(Icons.directions_boat,
              color: AppTheme.primary),
          title: Text('Booking #${b.bookingId}',
              style: const TextStyle(
                  fontWeight: FontWeight.w600, fontSize: 14)),
          subtitle: const Text(
              'Tap to view full booking details',
              style: TextStyle(fontSize: 12)),
          trailing: const Icon(Icons.chevron_right, size: 18),
          onTap: () {},
        ),
      ),
    );
  }
}

// ── Transactions Tab ──────────────────────────────────────────────────────────

class _TransactionsTab extends StatelessWidget {
  final Brokerage brokerage;
  const _TransactionsTab({required this.brokerage});

  static final Map<String, List<BrokerageTransaction>> _data = {
    '1684': [
      BrokerageTransaction(
          id: 'SO-2209',
          name: 'SO-2209',
          type: TransactionType.sale,
          status: TransactionStatus.confirmed,
          brokerageId: '1684',
          counterparty: 'ABC Metals',
          material: 'Non-Ferrous Goods',
          quantity: 200,
          uom: 'MT',
          unitPrice: 92,
          totalAmount: 18400,
          currency: '\$',
          transactionDate: DateTime(2025, 9, 5)),
      BrokerageTransaction(
          id: 'PO-3301',
          name: 'PO-3301',
          type: TransactionType.purchase,
          status: TransactionStatus.confirmed,
          brokerageId: '1684',
          counterparty: 'GHI Steels',
          material: 'Non-Ferrous Goods',
          quantity: 200,
          uom: 'MT',
          unitPrice: 77,
          totalAmount: 15400,
          currency: '\$',
          transactionDate: DateTime(2025, 9, 5)),
    ],
    '1685': [
      BrokerageTransaction(
          id: 'SO-2207',
          name: 'SO-2207',
          type: TransactionType.sale,
          status: TransactionStatus.pending,
          brokerageId: '1685',
          counterparty: 'DEF Company',
          material: 'Electronic Scrap',
          quantity: 100,
          uom: 'MT',
          unitPrice: 140,
          totalAmount: 14000,
          currency: '\$',
          transactionDate: DateTime(2025, 9, 10)),
      BrokerageTransaction(
          id: 'PO-3298',
          name: 'PO-3298',
          type: TransactionType.purchase,
          status: TransactionStatus.pending,
          brokerageId: '1685',
          counterparty: 'ABC Metals Supplier',
          material: 'Electronic Scrap',
          quantity: 95,
          uom: 'MT',
          unitPrice: 115,
          totalAmount: 10925,
          currency: '\$',
          transactionDate: DateTime(2025, 9, 8)),
    ],
    '1681': [
      BrokerageTransaction(
          id: 'SO-2210',
          name: 'SO-2210',
          type: TransactionType.sale,
          status: TransactionStatus.invoiced,
          brokerageId: '1681',
          counterparty: 'ABC Metals',
          material: 'Non-Ferrous Goods',
          quantity: 520,
          uom: 'MT',
          unitPrice: 100,
          totalAmount: 52000,
          currency: '\$',
          transactionDate: DateTime(2025, 8, 20),
          invoiceNo: 'INV-5521'),
      BrokerageTransaction(
          id: 'PO-3301',
          name: 'PO-3301',
          type: TransactionType.purchase,
          status: TransactionStatus.confirmed,
          brokerageId: '1681',
          counterparty: 'GHI Steels',
          material: 'Non-Ferrous Goods',
          quantity: 500,
          uom: 'MT',
          unitPrice: 77,
          totalAmount: 38500,
          currency: '\$',
          transactionDate: DateTime(2025, 8, 18)),
    ],
    '1678': [
      BrokerageTransaction(
          id: 'SO-2208',
          name: 'SO-2208',
          type: TransactionType.sale,
          status: TransactionStatus.paid,
          brokerageId: '1678',
          counterparty: 'ABC Metals',
          material: 'Aluminum',
          quantity: 250,
          uom: 'MT',
          unitPrice: 119,
          totalAmount: 29750,
          currency: '\$',
          transactionDate: DateTime(2025, 8, 10),
          invoiceNo: 'INV-5488'),
      BrokerageTransaction(
          id: 'PO-3299',
          name: 'PO-3299',
          type: TransactionType.purchase,
          status: TransactionStatus.paid,
          brokerageId: '1678',
          counterparty: 'DEF Company',
          material: 'Aluminum',
          quantity: 250,
          uom: 'MT',
          unitPrice: 88,
          totalAmount: 22000,
          currency: '\$',
          transactionDate: DateTime(2025, 8, 5),
          invoiceNo: 'PINV-0852'),
    ],
  };

  List<BrokerageTransaction> get _transactions =>
      _data[brokerage.id] ?? [];

  String _fmtNum(double n) => n
      .toStringAsFixed(n.truncateToDouble() == n ? 0 : 2)
      .replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (m) => '${m[1]},');

  Color _txStatusColor(TransactionStatus s) {
    switch (s) {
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
    final txns = _transactions;

    if (txns.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.receipt_long_outlined,
                size: 48, color: AppTheme.textSecondary),
            const SizedBox(height: 12),
            const Text('No transactions yet',
                style: TextStyle(color: AppTheme.textSecondary)),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white),
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Create Transaction'),
              onPressed: () {},
            ),
          ],
        ),
      );
    }

    final sales =
        txns.where((t) => t.type == TransactionType.sale);
    final purchases =
        txns.where((t) => t.type == TransactionType.purchase);
    final totalSales =
        sales.fold<double>(0, (sum, t) => sum + (t.totalAmount ?? 0));
    final totalPurchases = purchases.fold<double>(
        0, (sum, t) => sum + (t.totalAmount ?? 0));
    final margin = totalSales - totalPurchases;

    return Column(
      children: [
        Container(
          color: AppTheme.primary.withOpacity(0.05),
          padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              _SummaryChip(
                  label: 'Sales',
                  value: '\$${_fmtNum(totalSales)}',
                  color: AppTheme.statusComplete),
              const SizedBox(width: 16),
              _SummaryChip(
                  label: 'Purchases',
                  value: '\$${_fmtNum(totalPurchases)}',
                  color: AppTheme.statusCancelled),
              const SizedBox(width: 16),
              _SummaryChip(
                  label: 'Margin',
                  value: '\$${_fmtNum(margin)}',
                  color: margin >= 0
                      ? AppTheme.primary
                      : AppTheme.statusCancelled),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.only(bottom: 24),
            itemCount: txns.length,
            itemBuilder: (context, i) {
              final t = txns[i];
              final isSale = t.type == TransactionType.sale;
              final statusColor = _txStatusColor(t.status);
              return Card(
                child: InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => TransactionDetailScreen(
                              transaction: t))),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 18,
                          backgroundColor: (isSale
                                  ? AppTheme.statusComplete
                                  : AppTheme.statusCancelled)
                              .withOpacity(0.1),
                          child: Icon(
                            isSale
                                ? Icons.trending_up
                                : Icons.trending_down,
                            size: 18,
                            color: isSale
                                ? AppTheme.statusComplete
                                : AppTheme.statusCancelled,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(t.name,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13)),
                              const SizedBox(height: 2),
                              Text(
                                '${t.counterparty ?? '—'} · ${t.material ?? '—'}',
                                style: const TextStyle(
                                    fontSize: 12,
                                    color: AppTheme.textSecondary),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            if (t.totalAmount != null)
                              Text(
                                '${isSale ? '+' : '-'}\$${_fmtNum(t.totalAmount!)}',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: isSale
                                      ? AppTheme.statusComplete
                                      : AppTheme.statusCancelled,
                                ),
                              ),
                            const SizedBox(height: 2),
                            _TxStatusBadge(
                                label: t.status.label,
                                color: statusColor),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.statusComplete,
                      foregroundColor: Colors.white),
                  icon: const Icon(Icons.trending_up, size: 16),
                  label: const Text('Add Sale',
                      style: TextStyle(fontSize: 13)),
                  onPressed: () {},
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.statusCancelled,
                      foregroundColor: Colors.white),
                  icon:
                      const Icon(Icons.trending_down, size: 16),
                  label: const Text('Add Purchase',
                      style: TextStyle(fontSize: 13)),
                  onPressed: () {},
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ── Documents Tab ─────────────────────────────────────────────────────────────

class _DocumentsTab extends ConsumerWidget {
  final Brokerage brokerage;
  const _DocumentsTab({required this.brokerage});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final b = brokerage;
    final docsAsync = ref.watch(brokerageDocumentsProvider(b.id));
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Section(title: 'DOCUMENTATION STATUS', children: [
            _BoolField(
                label: 'Certificate of Origin',
                value: b.certificateOfOrigin),
            _Field(
                label: 'Documentation Status',
                value: b.documentationStatus,
                isLast: true),
          ]),
          docsAsync.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(24),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, s) => Padding(
              padding: const EdgeInsets.all(16),
              child: Text('Error: $e',
                  style: const TextStyle(
                      color: AppTheme.statusCancelled)),
            ),
            data: (docs) {
              if (docs.isEmpty) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: const [
                        Icon(Icons.upload_file_outlined,
                            color: AppTheme.textSecondary),
                        SizedBox(width: 12),
                        Text('No documents uploaded',
                            style: TextStyle(
                                color: AppTheme.textSecondary,
                                fontSize: 13)),
                      ],
                    ),
                  ),
                );
              }
              return Column(
                children: docs
                    .map((doc) => _DocumentCard(doc: doc))
                    .toList(),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: OutlinedButton.icon(
              icon: const Icon(Icons.upload_file, size: 18),
              label: const Text('Upload Document'),
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }
}

class _DocumentCard extends StatelessWidget {
  final BrokerageDocument doc;
  const _DocumentCard({required this.doc});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.insert_drive_file_outlined,
            color: AppTheme.primary),
        title: Text(doc.fileName,
            style: const TextStyle(
                fontWeight: FontWeight.w600, fontSize: 13)),
        subtitle: Text(doc.documentType.label,
            style: const TextStyle(fontSize: 12)),
        trailing: Text(
            '${doc.uploadDate.month}/${doc.uploadDate.day}/${doc.uploadDate.year}',
            style: const TextStyle(
                fontSize: 11, color: AppTheme.textSecondary)),
      ),
    );
  }
}

// ── Activity Tab ──────────────────────────────────────────────────────────────

class _ActivityTab extends StatelessWidget {
  final Brokerage brokerage;
  const _ActivityTab({required this.brokerage});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        ListTile(
          leading: CircleAvatar(
              radius: 16,
              backgroundColor: AppTheme.primary,
              child: Icon(Icons.person, color: Colors.white, size: 16)),
          title: Text('Customer approval received',
              style: TextStyle(fontSize: 13)),
          subtitle: Text('Jason Riley · 2d ago',
              style: TextStyle(fontSize: 11)),
        ),
        Divider(height: 1),
        ListTile(
          leading: CircleAvatar(
              radius: 16,
              backgroundColor: AppTheme.statusInProgress,
              child: Icon(Icons.edit, color: Colors.white, size: 16)),
          title: Text('Status updated to In Progress',
              style: TextStyle(fontSize: 13)),
          subtitle: Text('Jason Riley · 3d ago',
              style: TextStyle(fontSize: 11)),
        ),
        Divider(height: 1),
        ListTile(
          leading: CircleAvatar(
              radius: 16,
              backgroundColor: AppTheme.statusComplete,
              child: Icon(Icons.add, color: Colors.white, size: 16)),
          title: Text('Brokerage created',
              style: TextStyle(fontSize: 13)),
          subtitle: Text('Jason Riley · 5d ago',
              style: TextStyle(fontSize: 11)),
        ),
      ],
    );
  }
}
