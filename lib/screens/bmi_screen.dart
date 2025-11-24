// lib/screens/bmi_screen.dart
import 'package:flutter/material.dart';
import '../models/bmi_calculator.dart';

class BMIScreen extends StatefulWidget {
  const BMIScreen({super.key});

  @override
  State<BMIScreen> createState() => _BMIScreenState();
}

class _BMIScreenState extends State<BMIScreen> {
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();
  String _result = 'Introduce peso (kg) y altura (m)';
  Color _resultColor = Colors.black;

  void _calculate() {
    final double? weight = double.tryParse(_weightController.text);
    final double? height = double.tryParse(_heightController.text);

    if (weight == null || height == null || weight <= 0 || height <= 0) {
      setState(() {
        _result = 'Valores inválidos. Asegúrate de usar números positivos.';
        _resultColor = Colors.red;
      });
      return;
    }

    final Map<String, dynamic> result = BMICalculator.calculateIMC(weight, height);
    final double imc = result['imc'];
    final String category = result['categoria'];

    setState(() {
      _result = 'IMC: $imc\nCategoría: $category';
      // Cambiar color según la categoría (simple)
      if (category.contains('Normal')) {
        _resultColor = Colors.green;
      } else if (category.contains('Bajo peso') || category.contains('Sobrepeso')) {
        _resultColor = Colors.orange;
      } else {
        _resultColor = Colors.red;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('1. Calculadora de IMC')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            TextField(
              controller: _weightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Peso (kg)'),
            ),
            TextField(
              controller: _heightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Altura (m)'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _calculate,
              child: const Text('Calcular IMC'),
            ),
            const SizedBox(height: 30),
            Text(
              _result,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _resultColor),
            ),
          ],
        ),
      ),
    );
  }
}