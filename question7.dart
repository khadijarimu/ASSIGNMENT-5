import 'dart:io';

void main() async {
  final file = File('students.csv');
  var students = [
    ['Alice', '20', 'Dhaka'],
    ['Bob', '22', 'Chittagong'],
    ['Charlie', '19', 'Khulna'],
  ];
  await file.writeAsString(students.map((s) => s.join(',')).join('\n'));
  (await file.readAsLines()).forEach((line) {
    var f = line.split(',');
    print('Name: ${f[0]}, Age: ${f[1]}, Address: ${f[2]}');
  });
}
