// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:kosfinder_mini/main.dart';

void main() {
  testWidgets('KosFinder Mini memenuhi seluruh skenario uji', (tester) async {
    await tester.pumpWidget(const KosFinderMini());

    // 1. Aplikasi dibuka: 6 data kos terlihat.
    expect(find.byType(Card), findsNWidgets(6));
    expect(find.text('Kos Melati'), findsOneWidget);
    expect(find.text('Kos Teratai'), findsOneWidget);

    // 2. Cari "mel": hanya Kos Melati.
    await tester.enterText(find.byType(TextField), 'mel');
    await tester.pump();
    expect(find.byType(Card), findsOneWidget);
    expect(find.text('Kos Melati'), findsOneWidget);

    // 3. Cari "MEL": hasil sama (case-insensitive).
    await tester.enterText(find.byType(TextField), 'MEL');
    await tester.pump();
    expect(find.byType(Card), findsOneWidget);
    expect(find.text('Kos Melati'), findsOneWidget);

    // 4. Cari "xyz": pesan Kos tidak ditemukan.
    await tester.enterText(find.byType(TextField), 'xyz');
    await tester.pump();
    expect(find.byType(Card), findsNothing);
    expect(find.text('Kos tidak ditemukan'), findsOneWidget);

    // Reset pencarian untuk menguji tombol favorit.
    await tester.enterText(find.byType(TextField), '');
    await tester.pump();

    // 5. Klik favorit dua kali: ikon on -> off.
    final firstFavButton = find.byType(IconButton).first;
    expect(find.byIcon(Icons.favorite), findsNothing);

    await tester.tap(firstFavButton);
    await tester.pump();
    expect(find.byIcon(Icons.favorite), findsOneWidget);

    await tester.tap(firstFavButton);
    await tester.pump();
    expect(find.byIcon(Icons.favorite), findsNothing);
  });
}
