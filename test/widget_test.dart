import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dina/main.dart';

void main() {
  testWidgets('App renders library home', (WidgetTester tester) async {
    final oldOnError = FlutterError.onError;
    FlutterError.onError = (FlutterErrorDetails details) {
      final message = details.exceptionAsString();
      if (message.contains('HTTP request failed') ||
          message.contains('NetworkImage') ||
          message.contains('Invalid image data')) {
        return;
      }
      oldOnError?.call(details);
    };
    addTearDown(() => FlutterError.onError = oldOnError);

    await tester.binding.setSurfaceSize(const Size(1400, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const PerpustakaanApp());
    await tester.pump();

    expect(find.text('DINA'), findsWidgets);
    expect(find.text('Katalog Buku'), findsWidgets);
    expect(find.text('Cari judul, penulis, atau kategori...'), findsOneWidget);
  });
}
