import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:very_good_coffee/l10n/l10n.dart';
import 'package:very_good_coffee/random_coffee_image/view/widgets/refresh_coffee_image_button.dart';

import '../../../helpers/helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('RefreshCoffeeImageButton', () {
    testWidgets('renders correctly and triggers callback', (tester) async {
      var tapped = false;

      await tester.pumpApp(
        RefreshCoffeeImageButton(
          onPressed: () => tapped = true,
        ),
      );

      final context = tester.element(find.byType(RefreshCoffeeImageButton));
      final textFinder = find.text(context.l10n.randomCoffeeImageRefreshLabel);

      expect(textFinder, findsOneWidget);
      expect(find.byIcon(Icons.refresh), findsOneWidget);

      await tester.tap(textFinder);

      expect(tapped, isTrue);
    });
  });
}
