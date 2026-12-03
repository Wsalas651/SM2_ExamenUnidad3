import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:sitra_luz/core/views/acerca_de_view.dart';

void main() {
  testWidgets(
    'Acerca de muestra la versión real del paquete y el número del workflow',
    (tester) async {
      PackageInfo.setMockInitialValues(
        appName: 'SITRA-Luz',
        packageName: 'pe.sitraluz.app',
        version: '1.0.1',
        buildNumber: '42',
        buildSignature: '',
      );
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(const MaterialApp(home: AcercaDeView()));
      await tester.pumpAndSettle();
      expect(find.text('Versión 1.0.1'), findsOneWidget);
      expect(find.text('Compilación 42'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
