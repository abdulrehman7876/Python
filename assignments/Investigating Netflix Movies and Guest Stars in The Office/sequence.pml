@startuml
actor Librarian
actor Member
participant "Library System" as LS
participant "Database" as DB

Member -> LS: Search Book
LS -> DB: Query Book Information
DB --> LS: Return Book Details
LS --> Member: Display Book Information

Member -> LS: Request Book Issue
LS -> Librarian: Validate Member & Book
Librarian -> DB: Update Book Status (Issued)
DB --> Librarian: Confirmation
Librarian --> LS: Book Issued Confirmation
LS --> Member: Notify Book Issued
@enduml
