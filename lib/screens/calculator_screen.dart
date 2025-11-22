import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';
import 'history_screen.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});
  
  Widget buildButton(BuildContext context, String text) {
    final provider = Provider.of<CalculatorProvider>(context, listen: false);
    return Expanded(
      child: Container(
        margin: EdgeInsets.all(8),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(padding: EdgeInsets.all(22)),
          onPressed: () {
            if (text == "C") {
              provider.clear();
            } else if (text == "⌫") {
              provider.backspace();
            } else if (text == "=") {
              provider.calculate();
            } else {
              provider.addValue(text);
            }
          },
          child: Text(
            text,
            style: TextStyle(fontSize: 25),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CalculatorProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Calculator"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            tooltip: "View History",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const HistoryScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            alignment: Alignment.centerRight,
            padding: EdgeInsets.all(20),
            child: Text(
              provider.input,
              style: TextStyle(fontSize: 30, color: Colors.white70),
            ),
          ),
          Container(
            alignment: Alignment.centerRight,
            padding: EdgeInsets.all(20),
            child: Text(
              provider.output,
              style: TextStyle(fontSize: 45, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Divider()),
          Column(
            children: [
              Row(children: [buildButton(context, "7"), buildButton(context, "8"), buildButton(context, "9"), buildButton(context, "÷")]),
              Row(children: [buildButton(context, "4"), buildButton(context, "5"), buildButton(context, "6"), buildButton(context, "×")]),
              Row(children: [buildButton(context, "1"), buildButton(context, "2"), buildButton(context, "3"), buildButton(context, "-")]),
              Row(children: [buildButton(context, "0"), buildButton(context, "."), buildButton(context, "C"), buildButton(context, "+")]),
              Row(children: [buildButton(context, "⌫"), buildButton(context, "=")]),
            ],
          )
        ],
      ),
    );
  }
}
