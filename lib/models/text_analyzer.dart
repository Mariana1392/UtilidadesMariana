// lib/models/text_analyzer.dart
class TextAnalyzer {
  static Map<String, dynamic> analyze(String texto) {
    // 1. Palabras
    final List<String> palabras = texto
        .replaceAll(RegExp(r'[^\w\s]'), '')
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    final int numPalabras = palabras.length;

    // 2. Caracteres
    final int numCaracteres = texto.length;
    
    final String textoLimpio = texto.toLowerCase().replaceAll(RegExp(r'[^a-z]'), '');

    // 3. Vocales y Consonantes
    final RegExp vocalesRegExp = RegExp(r'[aeiouáéíóú]');
    final int numVocales = vocalesRegExp.allMatches(textoLimpio).length;
    final int numConsonantes = textoLimpio.length - numVocales;

    // 4. Palabra más larga
    String palabraMasLarga = '';
    for (String palabra in palabras) {
      if (palabra.length > palabraMasLarga.length) {
        palabraMasLarga = palabra;
      }
    }

    return {
      'num_palabras': numPalabras,
      'num_caracteres': numCaracteres,
      'num_vocales': numVocales,
      'num_consonantes': numConsonantes,
      'palabra_mas_larga': palabraMasLarga.isEmpty ? 'N/A' : palabraMasLarga,
    };
  }
}