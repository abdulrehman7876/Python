@startuml
start
:User Logs In;
if (Is Librarian?) then (yes)
  :Display Librarian Menu;
  :Add/Remove Books;
  :Manage Members;
else (no)
  :Display Member Menu;
  :Search Book;
  if (Book Available?) then (yes)
    :Borrow Book;
  else (no)
    :Show "Book Not Available";
  endif
endif
stop
@enduml
