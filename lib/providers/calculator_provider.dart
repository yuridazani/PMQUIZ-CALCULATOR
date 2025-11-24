import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart'; 

class CalculatorProvider extends ChangeNotifier {
  String _input = '';
  String _result = '0';

  String get input => _input;
  String get result => _result;

  void onBtnClick(String btnVal) {
    if (btnVal == 'AC') {
      _input = '';
      _result = '0';
    } else if (btnVal == '⌫') {
      if (_input.isNotEmpty) {
        _input = _input.substring(0, _input.length - 1);
      }
    } else if (btnVal == '=') {
      _calculate();
    } else {
      _input += btnVal;
    }
    notifyListeners();
  }

  void _calculate() {
    try {
      String finalInput = _input.replaceAll('x', '*').replaceAll('÷', '/');

      
      Parser p = Parser();
      Expression exp = p.parse(finalInput);
      ContextModel cm = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, cm);
      
      _result = eval.toString();
      if (_result.endsWith(".0")) {
        _result = _result.substring(0, _result.length - 2);
      }
    } catch (e) {
      _result = "Error";
    }
    notifyListeners();
  }
}