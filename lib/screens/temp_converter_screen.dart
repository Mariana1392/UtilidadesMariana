// lib/screens/temp_converter_screen.dart
import 'package:flutter/material.dart';
import '../models/temperature_converter.dart';

class TempConverterScreen extends StatefulWidget {
  const TempConverterScreen({super.key});

  @override
  State<TempConverterScreen> createState() => _TempConverterScreenState();
}

class _TempConverterScreenState extends State<TempConverterScreen> {
  final TextEditingController _valueController = TextEditingController();
  TempUnit _fromUnit = TempUnit.Celsius;
  TempUnit _toUnit = TempUnit.Fahrenheit;
  String _result = 'Resultado de la conversión';

  void _convert() {
    final double? value = double.tryParse(_valueController.text);
    if (value == null) {
      setState(() {
        _result = 'Introduce un valor numérico válido.';
      });
      return;
    }

    final double converted = TemperatureConverter.convert(value, _fromUnit, _toUnit);
    setState(() {
      _result = '${value.toStringAsFixed(2)} $_fromUnit = ${converted.toStringAsFixed(2)} $_toUnit';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('4. Conversor de Temperaturas')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            TextField(
              controller: _valueController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Valor a convertir'),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildDropdown(_fromUnit, (TempUnit? newValue) {
                  setState(() {
                    _fromUnit = newValue!;
                  });
                }),
                const Icon(Icons.arrow_forward),
                _buildDropdown(_toUnit, (TempUnit? newValue) {
                  setState(() {
                    _toUnit = newValue!;
                  });
                }),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _convert,
              child: const Text('Convertir'),
            ),
            const SizedBox(height: 30),
            Text(_result, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown(TempUnit currentUnit, ValueChanged<TempUnit?> onChanged) {
    return DropdownButton<TempUnit>(
      value: currentUnit,
      items: TempUnit.values.map((TempUnit unit) {
        return DropdownMenuItem<TempUnit>(
          value: unit,
          child: Text(unit.toString().split('.').last),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }
}