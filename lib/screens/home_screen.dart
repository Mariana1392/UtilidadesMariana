// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'bmi_screen.dart';
import 'todo_screen.dart';
import 'temp_converter_screen.dart';
import 'text_analyzer_screen.dart';
import 'shopping_cart_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dart Exercises (5 States)'),
        backgroundColor: Colors.indigo,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: <Widget>[
          _buildExerciseTile(context, '1. Calculadora de IMC', const BMIScreen(), Colors.green),
          _buildExerciseTile(context, '3. Lista de Tareas (CRUD)', const TodoScreen(), Colors.blue),
          _buildExerciseTile(context, '4. Conversor de Temperaturas', const TempConverterScreen(), Colors.orange),
          _buildExerciseTile(context, '5. Analizador de Texto', const TextAnalyzerScreen(), Colors.purple),
          _buildExerciseTile(context, '6. Carrito de Compras', const ShoppingCartScreen(), Colors.red),
        ],
      ),
    );
  }

  Widget _buildExerciseTile(BuildContext context, String title, Widget screen, Color color) {
    return Card(
      elevation: 5,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(Icons.calculate, color: color),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
        },
      ),
    );
  }
}