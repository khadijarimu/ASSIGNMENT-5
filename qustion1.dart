import 'dart:io';

void main() {
  var file = File('hello.txt');
  file.writeAsStringSync('Hello, my name is Rimu.');

  print('Name has been written to hello.txt successfully!');
}
