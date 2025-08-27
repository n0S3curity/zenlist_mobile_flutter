import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'list_providers.dart';
import 'models/list_item.dart';
import '../../theme/app_theme.dart';

class ListScreen extends ConsumerWidget {
  const ListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncList = ref.watch(shoppingListProvider);

    return asyncList.when(
      loading: () => Center(child: Lottie.asset('assets/lottie/cart-loading.json', width: 180)),
      error: (e, st) => Center(child: Text('Failed to load list\n$e')),
      data: (items) => _ListView(items: items),
    );
  }
}

class _ListView extends ConsumerWidget {
  const _ListView({required this.items});
  final List<ListItem> items;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (items.isEmpty) {
      return Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.shopping_cart_outlined, size: 48, color: AppTheme.primary),
          const SizedBox(height: 8),
          Text('אין פריטים ברשימה', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 4),
          Text('כשתוסיף מוצרים — הם יופיעו כאן.', style: Theme.of(context).textTheme.bodyMedium),
        ]),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      itemBuilder: (c, i) {
        final item = items[i];
        return Dismissible(
          key: ValueKey(item.id),
          background: Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 16),
            color: Colors.red.shade300,
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          direction: DismissDirection.endToStart,
          onDismissed: (_) {
            ScaffoldMessenger.of(c).showSnackBar(SnackBar(content: Text('Deleted ${item.name}')));
            // TODO: call repo.deleteItem(item.id)
          },
          child: Material(
            color: Colors.white,
            elevation: 0.5,
            borderRadius: BorderRadius.circular(16),
            child: ListTile(
              leading: Checkbox(
                value: item.done,
                onChanged: (_) {
                  // TODO: repo.setDone(item.id, !item.done)
                },
              ),
              title: Text(item.name),
              subtitle: item.category != null ? Text(item.category!) : null,
              trailing: _QtyStepper(
                qty: item.quantity,
                onChange: (q) {
                  // TODO: repo.updateQty(item.id, q)
                  ScaffoldMessenger.of(c).showSnackBar(SnackBar(content: Text('Quantity: $q')));
                },
              ),
            ),
          ),
        );
      },
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemCount: items.length,
    );
  }
}

class _QtyStepper extends StatelessWidget {
  const _QtyStepper({required this.qty, required this.onChange});
  final int qty;
  final ValueChanged<int> onChange;

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      IconButton(icon: const Icon(Icons.remove_circle_outline), onPressed: qty > 1 ? () => onChange(qty - 1) : null),
      Text('$qty', style: const TextStyle(fontWeight: FontWeight.w600)),
      IconButton(icon: const Icon(Icons.add_circle_outline), onPressed: () => onChange(qty + 1)),
    ]);
  }
}
