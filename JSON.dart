import 'dart:convert';
// import 'dart:io'; // 'dart:io' is not supported by DartPad.

class DataEntry {
  final String name;
  final int value;
  DataEntry(this.name, this.value);
  @override
  String toString() => 'DataEntry(name: "$name", value: $value)';
  factory DataEntry.fromJson(Map<String, dynamic> json) {
    if (json['name'] is! String || json['value'] is! int) {
      throw FormatException('Invalid JSON entry.');
    }
    return DataEntry(json['name'], json['value']);
  }
}

List<DataEntry> parseJson(String s) {
  final parsed = jsonDecode(s);
  if (parsed is! List) throw FormatException('Expected list.');
  return parsed
      .map((e) => DataEntry.fromJson(e as Map<String, dynamic>))
      .toList();
}

List<DataEntry> parseCsv(String s) {
  final lines = s.trim().split('\n');
  if (lines.length <= 1) return [];
  return lines.skip(1).where((l) => l.trim().isNotEmpty).map((l) {
    final parts = l.split(',');
    if (parts.length != 2) throw FormatException('Invalid CSV line: $l');
    return DataEntry(parts[0].trim(), int.parse(parts[1].trim()));
  }).toList();
}

void main() {
  // Removed args as dart:io and command-line args are not supported in DartPad.
  // Sample JSON content
  final jsonContent = '''
[
  {"name": "Apple", "value": 10},
  {"name": "Banana", "value": 20},
  {"name": "Cherry", "value": 30}
]
''';

  // Sample CSV content
  final csvContent = '''
Fruit,Quantity
Orange,15
Grape,25
Mango,35
''';

  print('--- Parsing JSON ---');
  try {
    final jsonEntries = parseJson(jsonContent);
    jsonEntries.forEach(print);
  } on FormatException catch (e) {
    print('Error parsing JSON: $e');
  }

  print('\n--- Parsing CSV ---');
  try {
    final csvEntries = parseCsv(csvContent);
    csvEntries.forEach(print);
  } on FormatException catch (e) {
    print('Error parsing CSV: $e');
  }

  // Example of invalid JSON
  print('\n--- Parsing Invalid JSON ---');
  final invalidJson = '[{"name": "Pear", "value": "forty"}]';
  try {
    parseJson(invalidJson).forEach(print);
  } on FormatException catch (e) {
    print('Caught expected error: $e');
  }

  // Example of invalid CSV
  print('\n--- Parsing Invalid CSV ---');
  final invalidCsv = 'Item,Count,Extra\nMelon,50,Sweet';
  try {
    parseCsv(invalidCsv).forEach(print);
  } on FormatException catch (e) {
    print('Caught expected error: $e');
  }
}
