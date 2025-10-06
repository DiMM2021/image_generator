import 'dart:math';

final _random = Random();

Future<String> generate(String prompt) async {
  await Future.delayed(Duration(seconds: 2 + _random.nextInt(2)));

  if (_random.nextBool()) {
    throw Exception('Mock API error: failed to generate result');
  }

  return prompt;
}
