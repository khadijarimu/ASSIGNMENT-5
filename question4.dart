import 'dart:io';

void main() async {
  final sourceFile = File('hello.txt');
  final destinationFile = File('hello_copy.txt');
  try {
    await sourceFile.copy(destinationFile.path);
    print('File copied successfully to hello_copy.txt!');
  } catch (e) {
    print('Error: $e');
  }
}
