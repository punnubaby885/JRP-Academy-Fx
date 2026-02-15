import 'package:flutter/material.dart';
import 'add_trade.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("JRP Academy FX"),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          "Forex Trade Journal",
          style: TextStyle(fontSize: 20),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.amber,
        child: const Icon(Icons.add, color: Colors.black),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddTrade()),
          );
        },
      ),
    );
  }
}
