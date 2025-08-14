import 'package:tflite_flutter/tflite_flutter.dart';

class EmailModelHandler {
  late Interpreter interpreter;
  final int maxLen = 128;

  Future<void> loadModel() async {
    interpreter = await Interpreter.fromAsset('email_model.tflite');
  }

  List<int> tokenize(String text) {
    Map<String, int> wordIndex = {
      'urgent': 1,
      'meeting': 2,
      'hello': 3,
      'offer': 4,
      'free': 5,
      'money': 6,
    };

    List<int> tokens = text
        .toLowerCase()
        .split(RegExp(r'\s+'))
        .map((w) => wordIndex[w] ?? 0)
        .toList();

    return padSequence(tokens, maxLen);
  }

  List<int> padSequence(List<int> seq, int length) {
    if (seq.length > length) return seq.sublist(0, length);
    return List<int>.from(seq)..addAll(List.filled(length - seq.length, 0));
  }

  Future<int> classify(String emailText) async {
    List<int> input = tokenize(emailText);
    var inputTensor = [input];
    var outputTensor = List.filled(3, 0.0).reshape([1, 3]); // adjust if your output shape is different

    interpreter.run(inputTensor, outputTensor);

    double maxVal = outputTensor[0][0];
    int maxIdx = 0;
    for (int i = 1; i < outputTensor[0].length; i++) {
      if (outputTensor[0][i] > maxVal) {
        maxVal = outputTensor[0][i];
        maxIdx = i;
      }
    }

    return maxIdx; // index of predicted class
  }
}
