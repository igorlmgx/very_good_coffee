import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:very_good_coffee/favorites_gallery/view/widgets/gallery_error.dart';
import 'package:very_good_coffee/l10n/l10n.dart';

import '../../../helpers/helpers.dart';

class _MockBuildContext extends Mock implements BuildContext {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final context = _MockBuildContext();

  group('GalleryError', () {
    testWidgets('renders provided message and callback', (tester) async {
      var retried = false;

      await tester.pumpApp(
        GalleryError(
          message: 'error',
          onTryAgain: () {
            retried = true;
          },
        ),
      );

      expect(find.text('error'), findsOneWidget);

      final tryAgainText = context.l10n.favoritesGalleryErrorTryAgainLabel;

      await tester.tap(find.text(tryAgainText));
      expect(retried, isTrue);
    });

    testWidgets('falls back to localized generic message', (tester) async {
      await tester.pumpApp(
        GalleryError(
          onTryAgain: () {},
        ),
      );

      final context = tester.element(find.byType(GalleryError));

      expect(
        find.text(context.l10n.favoritesGalleryErrorGenericMessage),
        findsOneWidget,
      );
    });
  });
}
