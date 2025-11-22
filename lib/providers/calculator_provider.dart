import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class CalculatorProvider with ChangeNotifier {
  String _input = "";
  String _output = "0";
  final List<String> _history = [];

  String get input => _input;
  String get output => _output;
  List<String> get history => List.unmodifiable(_history);

  void addValue(String value) {
    _input += value;
    notifyListeners();
  }

  void clear() {
    _input = "";
    _output = "0";
    notifyListeners();
  }

  void backspace() {
    if (_input.isNotEmpty) {
      _input = _input.substring(0, _input.length - 1);
      notifyListeners();
    }
  }

  void calculate() {
    try {
      String exp = _input.replaceAll('×', '*').replaceAll('÷', '/');
      Parser p = Parser();
      Expression expression = p.parse(exp);
      ContextModel cm = ContextModel();
      double eval = expression.evaluate(EvaluationType.REAL, cm);
      _output = eval.toString();
      if (_input.isNotEmpty) {
        _history.insert(0, "$_input = $_output"); // latest on top
      }
    } catch (e) {
      _output = "Error";
    }
    notifyListeners();
  }

  void clearHistory() {
    _history.clear();
    notifyListeners();
  }
}
