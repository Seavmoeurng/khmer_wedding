import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:morkot_bridal/main.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  for (final size in [const Size(360, 740), const Size(430, 900)]) {
    testWidgets('full flow at ${size.width.toInt()}px, no overflow', (t) async {
      t.view.physicalSize = size;
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);

      await t.pumpWidget(const MorkotBridalApp());
      await settle(t, 1);
      expect(find.text('Get Started'), findsOneWidget);
      await t.tap(find.text('Get Started'));
      await settle(t, 2);

      // language + theme toggles
      await t.tap(find.text('EN').first);
      await settle(t, 3);
      expect(find.text('ទំព័រដើម'), findsOneWidget);
      await t.tap(find.byIcon(Icons.dark_mode_outlined).first);
      await settle(t, 4);
      await t.tap(find.text('KM').first);
      await settle(t, 5);

      // favorite on home
      await t.tap(find.byIcon(Icons.favorite_border).first);
      await settle(t, 6);

      // catalog + search
      await t.tap(find.text('Catalog').last);
      await settle(t, 7);
      await t.enterText(find.byType(SearchBar), 'Kat');
      await settle(t, 8);
      await t.enterText(find.byType(SearchBar), '');
      await settle(t, 9);

      // detail + booking
      await t.tap(find.byType(Card).first);
      await settle(t, 10);
      await t.tap(find.text('Book Fitting'));
      await settle(t, 11);
      await t.ensureVisible(find.text('Confirm appointment'));
      await t.tap(find.text('Confirm appointment'));
      await settle(t, 12);
      await t.tap(find.byIcon(Icons.arrow_back));
      await settle(t, 13);

      // ceremonies
      await t.tap(find.text('Ceremonies').last);
      await settle(t, 14);
      await t.scrollUntilVisible(find.text('Sompeas Ptem'), 200);
      await t.tap(find.text('Sompeas Ptem'));
      await settle(t, 15);
      await t.scrollUntilVisible(find.text('Bang Chhat Madaiy'), -200);
      await t.tap(find.text('Bang Chhat Madaiy'));
      await settle(t, 16);

      // bookings
      await t.tap(find.text('Bookings').last);
      await settle(t, 17);
      await t.tap(find.textContaining('Wishlist'));
      await settle(t, 18);
      expect(tester(t), isNull);
    });
  }
}

Object? tester(WidgetTester t) => t.takeException();

Future<void> settle(WidgetTester t, int step) async {
  await t.pumpAndSettle();
  expect(t.takeException(), isNull, reason: 'step $step');
}
