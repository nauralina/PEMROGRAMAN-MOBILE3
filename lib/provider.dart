import 'package:flutter/material.dart';

class CalculatorProvider extends ChangeNotifier {
  String _display = '0';
  String _fullExpression = '';
  double _firstNum = 0;
  double _secondNum = 0;
  String _operator = '';
  bool _shouldResetDisplay = false;

  String get display => _display;
  String get fullExpression => _fullExpression;

  void onNumberPressed(String number) {
    if (_display == '0' || _shouldResetDisplay) {
      _display = number;
      _shouldResetDisplay = false;
    } else {
      _display += number;
    }
    
    // Update full expression
    if (_operator.isNotEmpty && !_shouldResetDisplay) {
      _fullExpression = '$_firstNum $_operator $_display';
    } else if (_operator.isEmpty) {
      _fullExpression = _display;
    }
    
    notifyListeners();
  }

  void onOperatorPressed(String op) {
    _firstNum = double.parse(_display);
    _operator = op;
    _fullExpression = '$_firstNum $op';
    _shouldResetDisplay = true;
    notifyListeners();
  }

  void onEqualsPressed() {
    _secondNum = double.parse(_display);
    double result = 0;

    switch (_operator) {
      case '+':
        result = _firstNum + _secondNum;
        break;
      case '-':
        result = _firstNum - _secondNum;
        break;
      case '×':
        result = _firstNum * _secondNum;
        break;
      case '÷':
        result = _secondNum != 0 ? _firstNum / _secondNum : 0;
        break;
    }

    _display = result.toString();
    if (_display.endsWith('.0')) {
      _display = _display.substring(0, _display.length - 2);
    }
    
    _fullExpression = '$_firstNum $_operator $_secondNum = $_display';
    _operator = '';
    notifyListeners();
  }

  void onClearPressed() {
    _display = '0';
    _fullExpression = '';
    _firstNum = 0;
    _secondNum = 0;
    _operator = '';
    _shouldResetDisplay = false;
    notifyListeners();
  }
}