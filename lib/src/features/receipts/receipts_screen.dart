import 'package:flutter/material.dart';

class ReceiptsScreen extends StatelessWidget {
  const ReceiptsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: fetch /api/receipts with Dio; shape data as Map<(supermarket, city), List<Receipt>>
    return const Center(child: Text('Receipts (grouped by supermarket & city)'));
  }
}
