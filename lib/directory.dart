// M3A1: write these three functions with the instructor during the demo.

/// Stores [phone] under [name]. Adding the same name again replaces the number.
void addContact(Map<String, String> book, String name, String phone) {
  book[name] = phone;
}

/// Returns the number saved for [name], or "Not found" when there is none.
String lookup(Map<String, String> book, String name) {
  return book[name] ?? 'Not found';
}

/// Returns the names that start with [letter], ignoring capital letters, sorted A to Z.
List<String> namesStartingWith(Map<String, String> book, String letter) {
  final matches = book.keys
      .where((name) => name.toLowerCase().startsWith(letter.toLowerCase()))
      .toList();
  matches.sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
  return matches;
}

// The contact directory program. Type along with the instructor.
// Run it with: dart run lib/directory.dart
void main() {
  Map<String, String> book = {};
  print('Contacts: ${book.length}');

  addContact(book, 'Alice', '555-1234');
  addContact(book, 'Bob', '555-5678');
  addContact(book, 'Anna', '555-9999');
  print('Contacts: ${book.length}');

  print('Alice: ${lookup(book, 'Alice')}'); // exists
  print('Zed: ${lookup(book, 'Zed')}'); // missing -> Not found

  book.forEach((name, phone) {
    print('$name: $phone');
  });
}