import 'package:flutter/material.dart';

import '../../../../app/app_settings.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/pawsy_order.dart';
import '../viewmodels/account_view_model.dart';

class OrderHistoryPage extends StatelessWidget {
  const OrderHistoryPage({super.key, required this.accountViewModel});

  final AccountViewModel accountViewModel;

  @override
  Widget build(BuildContext context) {
    final english = AppSettingsScope.of(context).isEnglish;
    return Scaffold(
      appBar: AppBar(
        title: Text(english ? 'Orders & returns' : 'Siparişlerim ve iadeler'),
      ),
      body: AnimatedBuilder(
        animation: accountViewModel,
        builder: (context, _) {
          final orders = accountViewModel.orders;
          if (orders.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.receipt_long_outlined,
                      size: 54,
                      color: PawsyPalette.accent(context),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      english ? 'No orders yet' : 'Henüz siparişin yok',
                      style: TextStyle(
                        color: PawsyPalette.text(context),
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      english
                          ? 'Demo orders you complete will appear here.'
                          : 'Tamamladığın demo siparişler burada görünür.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: PawsyPalette.muted(context)),
                    ),
                  ],
                ),
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(18, 20, 18, 28),
            itemCount: orders.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) => _OrderCard(
              order: orders[index],
              accountViewModel: accountViewModel,
            ),
          );
        },
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.order, required this.accountViewModel});

  final PawsyOrder order;
  final AccountViewModel accountViewModel;

  @override
  Widget build(BuildContext context) {
    final english = AppSettingsScope.of(context).isEnglish;
    final date =
        '${order.createdAt.day.toString().padLeft(2, '0')}.${order.createdAt.month.toString().padLeft(2, '0')}.${order.createdAt.year}';
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: PawsyPalette.surface(context),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  english
                      ? 'Order #${order.id.substring(order.id.length - 6)}'
                      : 'Sipariş #${order.id.substring(order.id.length - 6)}',
                  style: TextStyle(
                    color: PawsyPalette.text(context),
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              Text(
                date,
                style: TextStyle(
                  color: PawsyPalette.muted(context),
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...order.items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 5),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '${item.name} × ${item.quantity}',
                      style: TextStyle(
                        color: PawsyPalette.muted(context),
                        fontSize: 13,
                      ),
                    ),
                  ),
                  Text(
                    '₺${item.subtotal.toStringAsFixed(2)}',
                    style: TextStyle(
                      color: PawsyPalette.text(context),
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Divider(height: 18),
          Row(
            children: [
              Expanded(
                child: Text(
                  english ? 'Demo order total' : 'Sipariş toplamı',
                  style: TextStyle(color: PawsyPalette.muted(context)),
                ),
              ),
              Text(
                '₺${order.total.toStringAsFixed(2)}',
                style: TextStyle(
                  color: PawsyPalette.accent(context),
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (order.returnRequested)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: PawsyPalette.soft(context),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                english
                    ? 'Return request received · ${order.returnReason}'
                    : 'İade talebi alındı · ${order.returnReason}',
                style: TextStyle(
                  color: PawsyPalette.accent(context),
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            )
          else
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () =>
                    _requestReturn(context, order, accountViewModel),
                icon: const Icon(Icons.assignment_return_outlined, size: 18),
                label: Text(
                  english ? 'Request a return' : 'İade talebi oluştur',
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              english
                  ? 'Returns are recorded as a local demo.'
                  : 'İadeler yerel demo kaydı olarak saklanır.',
              style: TextStyle(
                color: PawsyPalette.muted(context),
                fontSize: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> _requestReturn(
  BuildContext context,
  PawsyOrder order,
  AccountViewModel vm,
) async {
  final english = AppSettingsScope.of(context).isEnglish;
  const reasonsTr = [
    'Ürün beklediğim gibi değil',
    'Yanlış ürün seçtim',
    'Ürün hasarlı geldi',
    'Diğer',
  ];
  const reasonsEn = [
    'Not as expected',
    'Ordered by mistake',
    'Item arrived damaged',
    'Other',
  ];
  String reason = english ? reasonsEn.first : reasonsTr.first;
  final selected = await showDialog<String>(
    context: context,
    builder: (dialogContext) => StatefulBuilder(
      builder: (context, setDialogState) => AlertDialog(
        title: Text(english ? 'Return request' : 'İade talebi'),
        content: DropdownButtonFormField<String>(
          initialValue: reason,
          decoration: InputDecoration(
            labelText: english ? 'Reason' : 'İade nedeni',
          ),
          items: (english ? reasonsEn : reasonsTr)
              .map(
                (value) => DropdownMenuItem(value: value, child: Text(value)),
              )
              .toList(),
          onChanged: (value) {
            if (value != null) setDialogState(() => reason = value);
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(english ? 'Cancel' : 'Vazgeç'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, reason),
            child: Text(english ? 'Send request' : 'Talebi gönder'),
          ),
        ],
      ),
    ),
  );
  if (selected != null) await vm.requestReturn(order.id, selected);
}
