// lib/models/temperature_converter.dart
enum TempUnit { Celsius, Fahrenheit, Kelvin }

class TemperatureConverter {
  static double convert(double valor, TempUnit from, TempUnit to) {
    if (from == to) return valor;

    double tempC;
    switch (from) {
      case TempUnit.Celsius:
        tempC = valor;
        break;
      case TempUnit.Fahrenheit:
        tempC = (valor - 32) * 5 / 9;
        break;
      case TempUnit.Kelvin:
        tempC = valor - 273.15;
        break;
    }

    switch (to) {
      case TempUnit.Celsius:
        return tempC;
      case TempUnit.Fahrenheit:
        return (tempC * 9 / 5) + 32;
      case TempUnit.Kelvin:
        return tempC + 273.15;
    }
  }
}