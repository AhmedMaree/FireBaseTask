import 'package:cloud_functions/cloud_functions.dart';

Future<String> generateStory(String prompt) async {
  final functions = FirebaseFunctions.instanceFor(region: 'us-central1');
  final result = await functions.httpsCallable('generateStory').call({
    "prompt": prompt,
  });
  return result.data['story'];
}
