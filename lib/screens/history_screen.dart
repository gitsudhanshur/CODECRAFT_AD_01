import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CalculatorProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("History"),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            tooltip: "Clear history",
            onPressed: () {
              if (provider.history.isNotEmpty) {
                provider.clearHistory();
              }
            },
          )
        ],
      ),
      body: provider.history.isEmpty
          ? const Center(
              child: Text(
                "No history yet",
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: provider.history.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, index) {
                final item = provider.history[index];
                return ListTile(
                  leading: const Icon(Icons.history),
                  title: Text(
                    item,
                    style: const TextStyle(fontSize: 18),
                  ),
                );
              },
            ),
    );
  }
}
