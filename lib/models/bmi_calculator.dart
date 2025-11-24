// lib/models/bmi_calculator.dart
class BMICalculator {
  static Map<String, dynamic> calculateIMC(double pesoKg, double alturaM) {
    if (alturaM <= 0) {
      return {'imc': 0.0, 'categoria': 'Error: Altura inválida'};
    }

    double imc = pesoKg / (alturaM * alturaM);
    String categoria;

    if (imc < 18.5) {
      categoria = 'Bajo peso';
    } else if (imc >= 18.5 && imc < 24.9) {
      categoria = 'Normal';
    } else if (imc >= 25.0 && imc < 29.9) {
      categoria = 'Sobrepeso';
    } else {
      categoria = 'Obesidad';
    }

    return {
      'imc': double.parse(imc.toStringAsFixed(2)),
      'categoria': categoria,
    };
  }
}