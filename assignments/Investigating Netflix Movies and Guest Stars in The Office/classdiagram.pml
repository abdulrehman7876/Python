@startuml
class Book {
  - bookID : int
  - title : String
  - author : String
  - status : String
  + issueBook() : void
  + returnBook() : void
}

class Member {
  - memberID : int
  - name : String
  - email : String
  + register() : void
  + searchBook() : void
}

class Librarian {
  - librarianID : int
  - name : String
  + addBook() : void
  + removeBook() : void
  + issueBook() : void
}

class Library {
  - name : String
  - address : String
  + getBookList() : void
}

Library "1" --> "*" Book
Library "1" --> "*" Member
Library "1" --> "1" Librarian
Member "1" -- "*" Book : borrows >
Librarian "1" -- "*" Book : manages >
@enduml
