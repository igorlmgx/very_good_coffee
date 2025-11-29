import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:remote_coffee_image_repository/remote_coffee_image_repository.dart';
import 'package:very_good_coffee/random_coffee_image/bloc/random_coffee_image_bloc.dart';

class RandomCoffeeImagePage extends StatelessWidget {
  const RandomCoffeeImagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Random Coffee Image'),
      ),
      body: BlocProvider<RandomCoffeeImageBloc>(
        create: (context) => RandomCoffeeImageBloc(
          remoteCoffeeImageRepository: context.read<RemoteCoffeeImageRepository>(),
        )..add(const NewCoffeeImageRequested()),
        child: BlocBuilder<RandomCoffeeImageBloc, RandomCoffeeImageState>(
          builder: (context, state) {
            if (state is RandomCoffeeImageLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is RandomCoffeeImageSuccess) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.network(state.coffeeImageUrl),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        context.read<RandomCoffeeImageBloc>().add(
                          const NewCoffeeImageRequested(),
                        );
                      },
                      child: const Text('Fetch New Image'),
                    ),
                  ],
                ),
              );
            } else if (state is RandomCoffeeImageFailure) {
              return Center(child: Text('Error: ${state.errorMessage}'));
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }
}
