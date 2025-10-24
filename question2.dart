import 'dart:io';

void main() async {
  final file = File('names.txt');
  String friendName = 'Alice';
  try {
    if (await file.exists()) {
      await file.writeAsString('\n$friendName', mode: FileMode.append);
      print('Friend\'s name appended successfully!');
    } else {
      await file.writeAsString('YourName\n$friendName');
      print('File created and names added!');
    }
    String contents = await file.readAsString();
    print('\nCurrent names in file:\n$contents');
  } catch (e) {
    print('Error: $e');
  }
}
