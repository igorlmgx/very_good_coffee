import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_coffee_image_repository/local_coffee_image_repository.dart';
import 'package:remote_coffee_image_repository/remote_coffee_image_repository.dart';
import 'package:very_good_coffee/l10n/l10n.dart';
import 'package:very_good_coffee/random_coffee_image/view/random_coffee_image_page.dart';

class App extends StatelessWidget {
  const App({
    required RemoteCoffeeImageRepository remoteCoffeeImageRepository,
    required LocalCoffeeImageRepository localCoffeeImageRepository,
    super.key,
  })  : _remoteCoffeeImageRepository = remoteCoffeeImageRepository,
        _localCoffeeImageRepository = localCoffeeImageRepository;

  final RemoteCoffeeImageRepository _remoteCoffeeImageRepository;
  final LocalCoffeeImageRepository _localCoffeeImageRepository;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: _remoteCoffeeImageRepository),
        RepositoryProvider.value(value: _localCoffeeImageRepository),
      ],
      child: MaterialApp(
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.brown.shade500,
            secondary: Colors.brown.shade50,
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.brown,
            foregroundColor: Colors.white,
          ),
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const RandomCoffeeImagePage(),
      ),
    );
  }
}
