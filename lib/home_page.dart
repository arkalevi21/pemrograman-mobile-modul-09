import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'calc_controller.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final CalculatorController controller =
        Get.isRegistered<CalculatorController>()
            ? Get.find<CalculatorController>()
            : Get.put(CalculatorController());

    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Kalkulator GetX'),
            Text(
              'Aryasatya Kalevi F.K. - 103082400051',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Hapus Seluruh Riwayat',
            icon: const Icon(Icons.delete_sweep),
            onPressed: () {
              if (controller.historyList.isNotEmpty) {
                Get.defaultDialog(
                  title: 'Konfirmasi',
                  middleText: 'Hapus seluruh riwayat perhitungan?',
                  textConfirm: 'Hapus',
                  textCancel: 'Batal',
                  confirmTextColor: Colors.white,
                  buttonColor: Colors.red,
                  onConfirm: () {
                    Get.back();
                    controller.clearHistory();
                  },
                );
              } else {
                controller.clearHistory();
              }
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Form(
              key: controller.formKey,
              child: Column(
                children: [
                  TextFormField(
                    key: const Key('firstNumberField'),
                    controller: controller.num1Controller,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Angka Pertama',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.pin),
                    ),
                    validator: (val) {
                      if (val == null || val.trim().isEmpty) {
                        return 'Angka pertama wajib diisi';
                      }
                      if (double.tryParse(val.trim()) == null) {
                        return 'Masukkan format angka yang valid';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    key: const Key('secondNumberField'),
                    controller: controller.num2Controller,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Angka Kedua',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.pin),
                    ),
                    validator: (val) {
                      if (val == null || val.trim().isEmpty) {
                        return 'Angka kedua wajib diisi';
                      }
                      if (double.tryParse(val.trim()) == null) {
                        return 'Masukkan format angka yang valid';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildOpButton(
                  context,
                  controller,
                  '+',
                  'Tambah',
                  key: const Key('calculateButton'),
                ),
                _buildOpButton(context, controller, '-', 'Kurang'),
                _buildOpButton(context, controller, '*', 'Kali'),
                _buildOpButton(context, controller, '/', 'Bagi'),
              ],
            ),
            const Divider(height: 32, thickness: 1.5),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Riwayat Perhitungan',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Obx(
                  () => Text(
                    '${controller.historyList.length} item',
                    style: const TextStyle(color: Colors.grey),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Obx(() {
                if (controller.historyList.isEmpty) {
                  return const Center(
                    child: Text(
                      'Belum ada riwayat perhitungan.',
                      style: TextStyle(color: Colors.grey),
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: controller.historyList.length,
                  itemBuilder: (context, index) {
                    final item = controller.historyList[index];
                    return Card(
                      elevation: 1.5,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor:
                              Theme.of(context).colorScheme.primaryContainer,
                          child: Text(
                            item.operation,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        title: Text(
                          item.summaryText,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                        subtitle: Text(
                          item.description,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: IconButton(
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Colors.red,
                          ),
                          tooltip: 'Hapus item ini',
                          onPressed: () => controller.deleteHistory(index),
                        ),
                        onTap: () {
                          Get.to(() => DetailPage(calculation: item));
                        },
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOpButton(
    BuildContext context,
    CalculatorController controller,
    String symbol,
    String tooltip, {
    Key? key,
  }) {
    return Tooltip(
      message: tooltip,
      child: FilledButton.tonal(
        key: key,
        style: FilledButton.styleFrom(
          minimumSize: const Size(60, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onPressed: () => controller.calculate(symbol),
        child: Text(
          symbol,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
