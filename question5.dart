import 'dart:io';

void main() async {
  try {
    for (int i = 1; i <= 100; i++) {
      final file = File('file$i.txt');
      await file.writeAsString('This is file number $i');

      print('Created file$i.txt');
    }

    print('All 100 files created successfully!');
  } catch (e) {
    print('Error: $e');
  }
}
