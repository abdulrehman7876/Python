@startuml
actor Member
actor Librarian

rectangle "Library Management System" {
  usecase "Search Book" as UC1
  usecase "Borrow Book" as UC2
  usecase "Return Book" as UC3
  usecase "Add/Remove Book" as UC4
  usecase "Register Member" as UC5
}

Member --> UC1
Member --> UC2
Member --> UC3
Librarian --> UC2
Librarian --> UC3
Librarian --> UC4
Librarian --> UC5
@enduml
