import 'package:flutter/material.dart';

class AddTrade extends StatefulWidget {
  const AddTrade({super.key});

  @override
  State<AddTrade> createState() => _AddTradeState();
}

class _AddTradeState extends State<AddTrade> {
  final pair = TextEditingController();
  final entry = TextEditingController();
  final sl = TextEditingController();
  final tp = TextEditingController();

  double r = 0;

  void calculateR() {
    final e = double.tryParse(entry.text) ?? 0;
    final s = double.tryParse(sl.text) ?? 0;
    final t = double.tryParse(tp.text) ?? 0;

    final risk = (e - s).abs();
    final reward = (t - e).abs();

    setState(() {
      r = risk == 0 ? 0 : reward / risk;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Trade")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: pair, decoration: const InputDecoration(labelText: "Pair")),
            TextField(controller: entry, decoration: const InputDecoration(labelText: "Entry")),
            TextField(controller: sl, decoration: const InputDecoration(labelText: "Stop Loss")),
            TextField(controller: tp, decoration: const InputDecoration(labelText: "Take Profit")),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: calculateR, child: const Text("Calculate R")),
            const SizedBox(height: 10),
            Text(
              "R : ${r.toStringAsFixed(2)}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
