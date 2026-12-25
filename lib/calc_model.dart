class CalculationModel {
  final double num1;
  final double num2;
  final String operation;
  final double result;

  CalculationModel({
    required this.num1,
    required this.num2,
    required this.operation,
    required this.result,
  });

  static String formatNumber(double number) =>
      number == number.roundToDouble() ? number.toInt().toString() : '$number';

  String get operationName {
    switch (operation) {
      case '+':
        return 'penjumlahan';
      case '-':
        return 'pengurangan';
      case '*':
        return 'perkalian';
      case '/':
        return 'pembagian';
      default:
        return 'perhitungan';
    }
  }

  String get summaryText =>
      '${formatNumber(num1)} $operation ${formatNumber(num2)} = ${formatNumber(result)}';

  String get summary => summaryText;

  String get description =>
      'Hasil $operationName antara ${formatNumber(num1)} dan ${formatNumber(num2)} adalah ${formatNumber(result)}.';
}

typedef CalculatorModel = CalculationModel;