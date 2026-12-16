import 'package:flutter/material.dart';

class TemperatureConverter extends StatefulWidget {
  const TemperatureConverter({super.key});
  @override State<TemperatureConverter> createState() => _TemperatureConverterState();
}

class _TemperatureConverterState extends State<TemperatureConverter> {
  final _ctrl = TextEditingController();
  String _from = 'Celsius';
  double? _c, _f, _k;

  final _units = ['Celsius', 'Fahrenheit', 'Kelvin'];

  void _convert() {
    final val = double.tryParse(_ctrl.text);
    if (val == null) return;
    setState(() {
      switch (_from) {
        case 'Celsius':     _c = val; _f = val * 9/5 + 32; _k = val + 273.15;
        case 'Fahrenheit':  _f = val; _c = (val - 32) * 5/9; _k = _c! + 273.15;
        case 'Kelvin':      _k = val; _c = val - 273.15; _f = _c! * 9/5 + 32;
      }
    });
  }

  Widget _result(String unit, double? value) => ListTile(
    title: Text(unit),
    trailing: Text(value != null ? '${value.toStringAsFixed(2)} deg' : '-',
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Conversor de Temperatura')),
    body: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
      DropdownButtonFormField(value: _from, items: _units.map((u) => DropdownMenuItem(value: u, child: Text(u))).toList(),
        decoration: const InputDecoration(labelText: 'Unidad de entrada', border: OutlineInputBorder()),
        onChanged: (v) => setState(() => _from = v!)),
      const SizedBox(height: 12),
      TextField(controller: _ctrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Valor', border: OutlineInputBorder()),
        onSubmitted: (_) => _convert()),
      const SizedBox(height: 12),
      ElevatedButton(onPressed: _convert, child: const Text('Convertir')),
      const Divider(height: 32),
      _result('Celsius', _c), _result('Fahrenheit', _f), _result('Kelvin', _k),
    ])),
  );
}
