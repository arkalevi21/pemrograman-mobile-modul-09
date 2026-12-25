import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'calc_model.dart';

class CalculatorController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final TextEditingController num1Controller = TextEditingController();
  final TextEditingController num2Controller = TextEditingController();

  final RxList<CalculationModel> historyList = <CalculationModel>[].obs;

  void calculate(String operation) {
    if (!formKey.currentState!.validate()) {
      return;
    }
    final double? num1 = double.tryParse(num1Controller.text.trim());
    final double? num2 = double.tryParse(num2Controller.text.trim());

    if (num1 == null || num2 == null) {
      Get.snackbar(
        'Terjadi kesalahan',
        'Masukkan dua angka yang valid.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: const Color(0xFFFFECEC),
        colorText: const Color(0xFF9B2525),
      );
      return;
    }

    if (operation == '/' && num2 == 0) {
      Get.snackbar(
        'Terjadi kesalahan',
        'Pembagian dengan angka nol tidak diperbolehkan.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: const Color(0xFFFFECEC),
        colorText: const Color(0xFF9B2525),
      );
      return;
    }

    late double result;
    switch (operation) {
      case '+':
        result = num1 + num2;
        break;
      case '-':
        result = num1 - num2;
        break;
      case '*':
        result = num1 * num2;
        break;
      case '/':
        result = num1 / num2;
        break;
    }

    final newCalculation = CalculationModel(
      num1: num1,
      num2: num2,
      operation: operation,
      result: result,
    );

    historyList.insert(0, newCalculation);

    Get.snackbar(
      'Perhitungan berhasil',
      newCalculation.summaryText,
      snackPosition: SnackPosition.TOP,
      backgroundColor: const Color(0xFFE6F4EA),
      colorText: const Color(0xFF1B5E20),
    );
  }

  void clearHistory() {
    if (historyList.isNotEmpty) {
      historyList.clear();

      Get.snackbar(
        'Riwayat dibersihkan',
        'Semua riwayat perhitungan telah dihapus.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: const Color(0xFFE6F4EA),
        colorText: const Color(0xFF1B5E20),
      );
      return;
    }
    historyList.clear();
    Get.snackbar(
      'Riwayat dibersihkan',
      'Seluruh riwayat berhasil dihapus.',
      snackPosition: SnackPosition.TOP,
      backgroundColor: const Color(0xFFFFECEC),
      colorText: const Color(0xFF9B2525),
    );
  }

  void clearAllHistory() => clearHistory();

  void deleteHistory(int index) {
    final removedItem = historyList.removeAt(index);

    Get.snackbar(
      'Riwayat dihapus',
      'Perhitungan ${removedItem.summaryText} telah dihapus.',
      snackPosition: SnackPosition.TOP,
      backgroundColor: const Color(0xFFE6F4EA),
      colorText: const Color(0xFF1B5E20),
    );
  }

  @override
  void onClose() {
    num1Controller.dispose();
    num2Controller.dispose();
    super.onClose();
  }
}
