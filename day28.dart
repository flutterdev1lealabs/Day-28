import 'dart:io';

// 1. Search Function (Functional Dart)
// Uses an arrow function and .where() to filter the list
List<String> searchBooks(List<String> titles, {String? query}) {
  if (query == null || query.isEmpty) return titles;
  
  return titles
      .where((book) => book.toLowerCase().contains(query.toLowerCase()))
      .toList();
}

void main() {
  // Using a Set so we don't have duplicate book titles
  Set<String> library = {
    "The Conjuring",
    "Flutter for Beginners",
    "Dart Programming Guide"
  };

  bool isRunning = true;

  while (isRunning) {
    print("\n--- Library Management System ---");
    print("1. Add Book");
    print("2. Search Book");
    print("3. View All Books");
    print("4. Exit");
    stdout.write("Choose an option: ");

    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        // ADD BOOK LOGIC
        stdout.write("Enter the book title to add: ");
        String newBook = stdin.readLineSync() ?? "";
        if (newBook.isNotEmpty) {
          bool isAdded = library.add(newBook);
          print(isAdded ? "✅ Added successfully!" : "⚠️ Book already exists.");
        }
        break;

      case '2':
        // SEARCH BOOK LOGIC (Calling our Function)
        stdout.write("Enter search term: ");
        String? query = stdin.readLineSync();
        List<String> results = searchBooks(library.toList(), query: query);
        
        if (results.isEmpty) {
          print("❌ No matches found.");
        } else {
          print("🔍 Results: $results");
        }
        break;

      case '3':
        // VIEW ALL
        print("📚 Current Library: ${library.toList()}");
        break;

      case '4':
        // EXIT
        print("Exiting... Happy Reading!");
        isRunning = false;
        break;

      default:
        print("Invalid choice, please try again.");
    }
  }
}