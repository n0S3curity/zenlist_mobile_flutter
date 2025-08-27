import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'src/theme/app_theme.dart';
import 'src/shell/shell_scaffold.dart';
import 'src/features/list/list_screen.dart';
import 'src/features/receipts/receipts_screen.dart';

void main() {
  runApp(const ProviderScope(child: ZenListApp()));
}

class ZenListApp extends StatelessWidget {
  const ZenListApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = GoRouter(
      routes: [
        ShellRoute(
          builder: (context, state, child) => ShellScaffold(child: child),
          routes: [
            GoRoute(path: '/', name: 'list', builder: (c, s) => const ListScreen()),
            GoRoute(path: '/receipts', name: 'receipts', builder: (c, s) => const ReceiptsScreen()),
          ],
        ),
      ],
    );

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'ZenList',
      theme: AppTheme.light,
      routerConfig: router,
    );
  }
}
