import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pm_tugas_05_4243250038/widgets/tombol_favorit.dart';

void main() {
  testWidgets('Tombol favorit berubah jadi terisi saat ditekan',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: TombolFavorit(namaMenu: 'Nasi Goreng Medan'),
        ),
      ),
    );
    expect(find.byIcon(Icons.favorite_border), findsOneWidget);
    await tester.tap(find.byType(IconButton));
    await tester.pump();
    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(find.text('Nasi Goreng Medan ditambah ke favorit'),
        findsOneWidget);
  });
}