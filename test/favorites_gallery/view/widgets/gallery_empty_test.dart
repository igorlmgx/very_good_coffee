import 'package:flutter_test/flutter_test.dart';
import 'package:very_good_coffee/favorites_gallery/view/widgets/gallery_empty.dart';
import 'package:very_good_coffee/l10n/l10n.dart';

import '../../../helpers/helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('GalleryEmpty', () {
    testWidgets('displays localized empty message', (tester) async {
      await tester.pumpApp(const GalleryEmpty());

      final context = tester.element(find.byType(GalleryEmpty));

      expect(
        find.text(context.l10n.favoritesGalleryEmptyMessage),
        findsOneWidget,
      );
    });
  });
}
