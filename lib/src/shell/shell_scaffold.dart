import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ShellScaffold extends StatefulWidget {
  const ShellScaffold({super.key, required this.child});
  final Widget child;

  @override
  State<ShellScaffold> createState() => _ShellScaffoldState();
}

class _ShellScaffoldState extends State<ShellScaffold> {
  static const tabs = [
    ('/', Icons.list_alt_outlined, 'List'),
    ('/receipts', Icons.receipt_long_outlined, 'Receipts'),
    ('/products', Icons.shopping_bag_outlined, 'Products'),
    ('/statistics', Icons.query_stats_outlined, 'Stats'),
    ('/settings', Icons.settings_outlined, 'Settings'),
  ];

  int _currentIndexFor(String location) {
    final i = tabs.indexWhere((t) => location == t.$1);
    return i == -1 ? 0 : i;
  }

  void _goTo(int index) {
    context.go(tabs[index].$1);
  }

  @override
  Widget build(BuildContext context) {
    final idx = _currentIndexFor(GoRouter.of(context).routeInformationProvider.value.uri.path);
    return Scaffold(
      body: SafeArea(child: widget.child),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddProductSheet,
        icon: const Icon(Icons.add),
        label: const Text('Add'),
      ),
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: SizedBox(
          height: 64,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(tabs.length, (i) {
              final selected = i == idx;
              return InkResponse(
                onTap: () => _goTo(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: selected
                      ? BoxDecoration(
                          color: Theme.of(context).colorScheme.primary.withOpacity(.12),
                          borderRadius: BorderRadius.circular(16),
                        )
                      : null,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(tabs[i].$2, size: selected ? 26 : 22),
                      const SizedBox(height: 4),
                      Text(tabs[i].$3, style: TextStyle(fontSize: selected ? 12 : 11)),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }

  void _openAddProductSheet() {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (c) => const _AddProductSheet(),
    );
  }
}

class _AddProductSheet extends StatelessWidget {
  const _AddProductSheet();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16, right: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16, top: 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Add product', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          const TextField(decoration: InputDecoration(labelText: 'Name')),
          const SizedBox(height: 8),
          const TextField(decoration: InputDecoration(labelText: 'Quantity'), keyboardType: TextInputType.number),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Product added')));
            },
            child: const Text('Save'),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
