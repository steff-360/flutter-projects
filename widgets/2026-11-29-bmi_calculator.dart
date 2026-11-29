import 'package:flutter/material.dart';

class BmiCalculator extends StatefulWidget {
  const BmiCalculator({super.key});
  @override State<BmiCalculator> createState() => _BmiCalculatorState();
}

class _BmiCalculatorState extends State<BmiCalculator> {
  double _height = 170, _weight = 70;
  double get _bmi => _weight / ((_height / 100) * (_height / 100));
  String get _category => _bmi < 18.5 ? 'Bajo peso' : _bmi < 25 ? 'Normal' : _bmi < 30 ? 'Sobrepeso' : 'Obesidad';
  Color get _color => _bmi < 18.5 ? Colors.blue : _bmi < 25 ? Colors.green : _bmi < 30 ? Colors.orange : Colors.red;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Calculadora IMC')),
    body: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text('Altura: ${_height.round()} cm', style: const TextStyle(fontSize: 18)),
        Slider(value: _height, min: 100, max: 250, divisions: 150, label: '${_height.round()} cm', onChanged: (v) => setState(() => _height = v)),
        const SizedBox(height: 20),
        Text('Peso: ${_weight.round()} kg', style: const TextStyle(fontSize: 18)),
        Slider(value: _weight, min: 30, max: 200, divisions: 170, label: '${_weight.round()} kg', onChanged: (v) => setState(() => _weight = v)),
        const SizedBox(height: 40),
        Card(color: _color.withOpacity(0.1), child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(children: [
            Text('IMC', style: TextStyle(fontSize: 16, color: Colors.grey[600])),
            Text(_bmi.toStringAsFixed(1), style: TextStyle(fontSize: 64, fontWeight: FontWeight.bold, color: _color)),
            Text(_category, style: TextStyle(fontSize: 22, color: _color)),
          ]),
        )),
      ]),
    ),
  );
}
