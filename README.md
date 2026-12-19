# Shelfie — Personal Reading List App
CSCI 4311 Group Project  
**Group Name:** Flutter Flyers  
**Section:** 2 · **Group:** 23 · **Topic:** 23 — Reading List

Shelfie is a Flutter mobile application that helps users organize their personal reading list, track book progress (`To Read`, `Reading`, `Done`), write reading notes, and monitor reading statistics across genres.

---

## Members
1. **Nurul Aini Adila Binti Aminuddin** (2314782) — built: Home / Reading List (`home_screen.dart`, `book_card.dart`, `book.dart`)
2. **Wan Hana Humaira Binti Wan Kamal Shahrin** (2313718) — built: Book Details (`book_details_screen.dart`)
3. **Siti Maisarah Binti Abdul Aziz** (2316456) — built: Add / Edit Book (`book_form_screen.dart`)
4. **Nur Alya Nabilah Binti Mustaffa Kamal** (2310694) — built: Profile / About + Storage (`profile_screen.dart`, `book_storage.dart`, `main.dart`)

---

## How to run it
1. flutter pub get
2. flutter run

---

## Demo video (unlisted)
| Group | Demonstrates | Link |
| :--- | :--- | :--- |
| Flutter Flyers | Full walkthrough (Home, Details, Add/Edit + validation, Delete with confirm, Search/Filter, Profile, Extensions & Restart persistence) | https://youtu.be/C1qh_sakB9E |

---

## Features checklist

### Core spec:
- [x] 1. Four screens — list, detail, add/edit form, About (`ProfileScreen` includes About section)
- [x] 2. One model class with 5+ fields (`Book`: title, author, description, genre, status, pages, note)
- [x] 3. Full CRUD — add, read, edit, delete with confirm dialog
- [x] 4. Search / filter on the list
- [x] 5. Data survives a restart (`shared_preferences`)
- [x] 6. Form validation — at least 2 rules
- [x] 7. One custom widget reused in 2 places (`BookCard` / cover widgets)

### Extensions implemented:
- [x] **Color-Coded Status Badges:** Visual status badges to differentiate `To Read`, `Reading`, and `Done`.
- [x] **Deterministic Book Cover Palette:** Generates consistent, unique cover colors based on the book title and author.
- [x] **Editable Profile & Avatar Selection:** Allows users to edit their display name, username, and avatar.
- [x] **Empty State:** Shows a clean empty-state view when no books match or the list is empty.

---

## Contribution table
| Member | Matric No. | Assigned Screen / Module | Main Responsibilities | Files |
| :--- | :--- | :--- | :--- | :--- |
| **Nurul Aini Adila Binti Aminuddin** | 2314782 | Home / Reading List | Display books, search, filter by reading status, navigate to Book Details, delete books | `home_screen.dart`, `book_card.dart`, `book.dart` |
| **Wan Hana Humaira Binti Wan Kamal Shahrin** | 2313718 | Book Details | Display book information, Edit button, Delete button, delete confirmation dialog | `book_details_screen.dart` |
| **Siti Maisarah Binti Abdul Aziz** | 2316456 | Add / Edit Book | Create and edit books, input fields, reading status selection, form validation | `book_form_screen.dart` |
| **Nur Alya Nabilah Binti Mustaffa Kamal** | 2310694 | Profile / About + Storage | Profile UI, reading statistics, app information, save/load books using `shared_preferences`, integration | `profile_screen.dart`, `book_storage.dart`, `main.dart` |