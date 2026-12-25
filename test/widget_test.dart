import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:jurnal_modul_9/calc_controller.dart';
import 'package:jurnal_modul_9/main.dart';

void main() {
  setUp(() {
    Get.reset();
  });

  testWidgets('calculates and opens a history item', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await tester.enterText(find.byKey(const Key('firstNumberField')), '3');
    await tester.enterText(find.byKey(const Key('secondNumberField')), '3');
    await tester.tap(find.byKey(const Key('calculateButton')));
    await tester.pumpAndSettle();

    expect(find.text('3 + 3 = 6'), findsWidgets);
    await tester.tap(find.text('3 + 3 = 6').first);
    await tester.pumpAndSettle();

    expect(find.text('Detail Perhitungan'), findsOneWidget);
    expect(
      find.text('Hasil penjumlahan antara 3 dan 3 adalah 6.'),
      findsOneWidget,
    );
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
  });

  testWidgets('prevents division by zero', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await tester.enterText(find.byKey(const Key('firstNumberField')), '8');
    await tester.enterText(find.byKey(const Key('secondNumberField')), '0');
    final controller = Get.find<CalculatorController>();
    controller.calculate('/');
    await tester.pumpAndSettle();

    expect(
      find.text('Pembagian dengan angka nol tidak diperbolehkan.'),
      findsOneWidget,
    );
    expect(find.text('Belum ada riwayat perhitungan.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
  });
}