// lib/screens/text_analyzer_screen.dart
import 'package:flutter/material.dart';
import '../models/text_analyzer.dart';

class TextAnalyzerScreen extends StatefulWidget {
  const TextAnalyzerScreen({super.key});

  @override
  State<TextAnalyzerScreen> createState() => _TextAnalyzerScreenState();
}

class _TextAnalyzerScreenState extends State<TextAnalyzerScreen> {
  final TextEditingController _textController = TextEditingController();
  Map<String, dynamic> _analysisResult = {};

  void _analyzeText() {
    final String text = _textController.text;
    if (text.isEmpty) {
      setState(() {
        _analysisResult = {'message': 'Introduce texto para analizar.'};
      });
      return;
    }
    setState(() {
      _analysisResult = TextAnalyzer.analyze(text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('5. Analizador de Texto')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            TextField(
              controller: _textController,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: 'Introduce tu texto aquí',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => _analyzeText(), // Analizar al escribir
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _analyzeText,
              child: const Text('Analizar Texto'),
            ),
            const SizedBox(height: 30),
            _buildResultView(),
          ],
        ),
      ),
    );
  }

  Widget _buildResultView() {
    if (_analysisResult.isEmpty || _analysisResult.containsKey('message')) {
      return Text(_analysisResult['message'] ?? 'Esperando análisis...', style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic));
    }

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: _analysisResult.entries.map((entry) {
            String key = entry.key.replaceAll('_', ' ');
            String value = entry.value.toString();
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Text(
                '${key[0].toUpperCase()}${key.substring(1)}: ${value}',
                style: const TextStyle(fontSize: 16),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}