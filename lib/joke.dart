import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Joke {
  Joke({
    required this.type,
    required this.setUp,
    required this.punchLine,
    required this.id,
  });

  factory Joke.fromJson(Map<String, Object?> json) {
    return Joke(
      type: json['type']! as String,
      setUp: json['setup']! as String,
      punchLine: json['punchline']! as String,
      id: json['id']! as int,
    );
  }

  final String type;
  final String setUp;
  final String punchLine;
  final int id;
}

final randomJokeProvider = FutureProvider<Joke>((ref) async {
  final response = await Dio().get<Map<String, Object?>>(
    'https://official-joke-api.appspot.com/random_joke',
  );

  return Joke.fromJson(response.data!);
});
