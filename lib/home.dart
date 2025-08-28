import 'package:flutter/material.dart';
import 'package:random_joke/joke.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Random Jokes")),
      body: SizedBox.expand(
        child: Consumer(
          builder: (context, ref, child) {
            final randomJoke = ref.watch(randomJokeProvider);
            return Stack(
              alignment: Alignment.center,
              children: [
                randomJoke.when(
                  data: (joke) => SelectableText(
                    '${joke.setUp}\n\n${joke.punchLine}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 20),
                  ),
                  loading: () => const CircularProgressIndicator(),
                  error: (error, StackTrace) => SelectableText(
                    'Some error happened',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 20, color: Colors.red),
                  ),
                ),
                Positioned(
                  bottom: 20,
                  child: ElevatedButton(
                    onPressed: () => ref.invalidate(randomJokeProvider),
                    child: const Text("Another one"),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
