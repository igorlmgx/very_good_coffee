import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:network_image_mock/network_image_mock.dart';
import 'package:very_good_coffee/random_coffee_image/bloc/random_coffee_image_bloc.dart';
import 'package:very_good_coffee/random_coffee_image/view/widgets/network_coffee_image.dart';

import '../../../helpers/helpers.dart';

class _MockRandomCoffeeImageBloc
    extends MockBloc<RandomCoffeeImageEvent, RandomCoffeeImageState>
    implements RandomCoffeeImageBloc {}

class _FakeRandomCoffeeImageEvent extends Fake
    implements RandomCoffeeImageEvent {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    registerFallbackValue(_FakeRandomCoffeeImageEvent());
  });

  group('NetworkCoffeeImage', () {
    late RandomCoffeeImageBloc bloc;

    void setBlocState(RandomCoffeeImageState state) {
      when(() => bloc.state).thenReturn(state);
      whenListen(
        bloc,
        const Stream<RandomCoffeeImageState>.empty(),
        initialState: state,
      );
    }

    setUp(() {
      bloc = _MockRandomCoffeeImageBloc();
    });

    testWidgets('shows loader while image is loading', (tester) async {
      setBlocState(const RandomCoffeeImageLoading());

      await tester.pumpApp(
        BlocProvider.value(
          value: bloc,
          child: const SizedBox(
            height: 200,
            width: 200,
            child: NetworkCoffeeImage(),
          ),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('shows error icon when loading fails', (tester) async {
      setBlocState(const RandomCoffeeImageFailure(errorMessage: 'error'));

      await tester.pumpApp(
        BlocProvider.value(
          value: bloc,
          child: const SizedBox(
            height: 200,
            width: 200,
            child: NetworkCoffeeImage(),
          ),
        ),
      );

      expect(find.byIcon(Icons.error_outline), findsOneWidget);
    });

    testWidgets('renders image and notifies callback '
        'on success', (tester) async {
      const imageUrl = 'https://coffee.example/image.jpg';
      setBlocState(const RandomCoffeeImageSuccess(coffeeImageUrl: imageUrl));
      var callbackUrl = '';

      await mockNetworkImagesFor(() async {
        await tester.pumpApp(
          BlocProvider.value(
            value: bloc,
            child: SizedBox(
              height: 200,
              width: 200,
              child: NetworkCoffeeImage(
                onImageReady: (url) => callbackUrl = url,
              ),
            ),
          ),
        );

        await tester.pumpAndSettle();
      });

      expect(find.byType(Image), findsOneWidget);
      expect(callbackUrl, equals(imageUrl));
    });
  });
}
