import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'calc_model.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.calculation});

  final CalculationModel calculation;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Detail Perhitungan'),
            Text(
              'Aryasatya Kalevi F.K. - 103082400051',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
            ),
          ],
        ),
        leading: IconButton(
          tooltip: 'Kembali',
          onPressed: Get.back,
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  calculation.summaryText,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 16),
                Text('Angka pertama: ${_formatNumber(calculation.num1)}'),
                Text('Jenis operasi: ${calculation.operationName}'),
                Text('Angka kedua: ${_formatNumber(calculation.num2)}'),
                Text('Hasil: ${_formatNumber(calculation.result)}'),
                const Divider(height: 28),
                Text(calculation.description),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _formatNumber(double number) =>
      number == number.roundToDouble() ? number.toInt().toString() : '$number';
}
