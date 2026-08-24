class Book {
  String? title;
  String? author;
  bool? isBorrowed;
}

class Library {
  List<Book> books = [];

  void addBook(Book book) {
    books.add(book);
  }

  void borrowBook(String title) {
    for (Book book in books) {
      if (book.title == title) {
        if (book.isBorrowed == false) {
          book.isBorrowed = true;
          print("Book borrowed");
        } else {
          print("Book is already borrowed");
        }
      }
    }
  }

  void returnBook(String title) {
    for (Book book in books) {
      if (book.title == title) {
        book.isBorrowed = false;
        print("Book returned");
      }
    }
  }

  void displayBooks() {
    for (Book book in books) {
      print("Title: ${book.title}");
      print("Author: ${book.author}");
      print("Borrowed: ${book.isBorrowed}");
      print("----------------");
    }
  }
}

void main() {
  Book book1 = Book();
  book1.title = "Harry Potter";
  book1.author = "J.K. Rowling";
  book1.isBorrowed = false;

  Book book2 = Book();
  book2.title = "The Alchemist";
  book2.author = "Paulo Coelho";
  book2.isBorrowed = false;

  Library library = Library();

  library.addBook(book1);
  library.addBook(book2);

  library.displayBooks();

  library.borrowBook("Harry Potter");

  library.displayBooks();

  library.returnBook("Harry Potter");

  library.displayBooks();
}