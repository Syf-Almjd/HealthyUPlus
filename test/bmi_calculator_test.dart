// Widget tests for the BMI calculator screen (lib/MainPages/BMICalculator.dart).
//
// The BMI formula and the category thresholds live inside the screen's State
// class, so they are exercised through the UI: enter height and weight, tap
// "Calculate", then check the rendered BMI value, advice text and image.
//
// These tests only import BMICalculator.dart, so they do not need Firebase.

import 'package:bmihealth_malaysia/MainPages/BMICalculator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

const MethodChannel _toastChannel = MethodChannel('PonnamKarthik/fluttertoast');

Future<void> _pumpCalculator(WidgetTester tester) async {
  // fluttertoast talks to a native plugin; answer its calls in tests.
  tester.binding.defaultBinaryMessenger
      .setMockMethodCallHandler(_toastChannel, (MethodCall call) async => true);
  addTearDown(() => tester.binding.defaultBinaryMessenger
      .setMockMethodCallHandler(_toastChannel, null));

  await tester.pumpWidget(BMICalculator());
}

Future<void> _calculate(
  WidgetTester tester, {
  required String heightCm,
  required String weightKg,
  String age = '30',
}) async {
  final fields = find.byType(TextField);
  await tester.enterText(fields.at(0), heightCm);
  await tester.enterText(fields.at(1), weightKg);
  await tester.enterText(fields.at(2), age);

  final button = find.text('Calculate');
  await tester.ensureVisible(button);
  await tester.tap(button);
  await tester.pumpAndSettle();
}

String _shownAsset(WidgetTester tester) {
  // Image.asset(..., scale: 2) produces an ExactAssetImage.
  final provider = tester.widget<Image>(find.byType(Image)).image;
  if (provider is ExactAssetImage) return provider.assetName;
  return (provider as AssetImage).assetName;
}

void main() {
  testWidgets('result section is hidden before calculating', (tester) async {
    await _pumpCalculator(tester);

    expect(find.text('BMI Calculator'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(3));
    expect(find.textContaining('Details:'), findsNothing);
    expect(find.byType(Image), findsNothing);
  });

  group('BMI value and category', () {
    // BMI = weight(kg) / height(m)^2, rounded to two decimals.
    final cases = <Map<String, String>>[
      {
        'height': '170',
        'weight': '50',
        'bmi': '17.3',
        'asset': 'assets/skinny.png',
        'advice': 'Re-balance meals',
      },
      {
        'height': '100',
        'weight': '18.5',
        'bmi': '18.5',
        'asset': 'assets/skinny.png',
        'advice': 'Re-balance meals',
      },
      {
        'height': '170',
        'weight': '65',
        'bmi': '22.49',
        'asset': 'assets/normal.png',
        'advice': 'You body is Good!',
      },
      {
        'height': '170',
        'weight': '70',
        'bmi': '24.22',
        'asset': 'assets/risk.png',
        'advice': 'Start choosing healthier foods',
      },
      {
        'height': '170',
        'weight': '80',
        'bmi': '27.68',
        'asset': 'assets/overweight.png',
        'advice': 'Achieving and maintaining a healthy weight',
      },
      {
        'height': '170',
        'weight': '100',
        'bmi': '34.6',
        'asset': 'assets/fat.png',
        'advice': 'The most important strategies for preventing obesity',
      },
    ];

    for (final c in cases) {
      testWidgets(
          '${c['height']} cm / ${c['weight']} kg -> BMI ${c['bmi']} '
          '(${c['asset']})', (tester) async {
        await _pumpCalculator(tester);
        await _calculate(tester,
            heightCm: c['height']!, weightKg: c['weight']!);

        expect(find.text('Details: ${c['bmi']} BMI'), findsOneWidget);
        expect(find.textContaining(c['advice']!), findsOneWidget);
        expect(_shownAsset(tester), c['asset']);
        // Each category shows three external reading links.
        expect(find.byType(OutlinedButton), findsNWidgets(4));
      });
    }
  });

  testWidgets(
      'known issue: empty input is not blocked and throws a FormatException',
      (tester) async {
    await _pumpCalculator(tester);

    final button = find.text('Calculate');
    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pump();

    expect(tester.takeException(), isA<FormatException>());
    expect(find.textContaining('Details:'), findsNothing);
  });
}
