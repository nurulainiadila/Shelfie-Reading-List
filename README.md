# Shelfie - Personal Reading List App

**Group:** Flutter Flyers
**Course:** Mobile Application Development (CSCI 4311)

Shelfie is a Flutter mobile application that helps users to organize their personal reading list, tracking their book progress, write reading notes, and monitor statistic or summary of their reading list.

---

## How to Run
1. Open the project root folder in terminal.
2. Install all the dependencies needed:
    flutter pub get
3. Run the application (you can use an emulator, connect a device, or Chrome/Windows):
    flutter run

---

## Features Checklist

### Core Features
- [x] **Home/Reading List Screen:** Displays all saved books with title, author, genre, book count, and empty-state view.
- [x] **Search & Status Filtering:** Real-time search by title or author and filter by status of the books.
- [x] **Add New Book:** Validated form to add a book's title, author, page count, genre, reading status, description, and personal notes with a live book cover preview.
- [x] **Book Details Screen:** Displays full book metadata (cover banner, status badge, genre, page count, description, and personal notes) with empty-state fallbacks.
- [x] **Edit Book:** Form for user to edit the details of a book.
- [x] **Mark as Done / Undo & Safe Delete:** Button that can be tap to mark the book as done and can be reverted to previous state and confirmation pop up before deleting any book from the list.
- [x] **Profile & Reading Statistics:** Display the summary of user's details and progress such as book counts, total pages read, and genre page distribution.

### Extension Implemented
- [x] **Local Data Persistence:** Saving the data (any changes) even after the device restarted.
- [x] **Color-Coded Status Badges:** Visual status badge to diffrentiate the status of the book.
- [x] **Deterministic Book Cover Palette:** Generate different color of book cover.
- [x] **Editable Profile & Avatar Selection:** Allow user to edit their profile details.

---
## Team Contribution
|Member Name|Matric No.|Assigned Screen / Module|Main Responsibilities|Files|
|:---|:---|:---|:---|:---|
|**Nurul Aini Adila Binti Aminuddin**|**2314782**|Home / Reading List|Display books, search, filter by reading status, navigate to Book Details, delete books|**home_screen.dart, book_card.dart, book.dart**|
|**Wan Hana Humaira Binti Wan Kamal Shahrin**|**2313718**|Book Details|Display book information, Edit button, Delete button, delete confirmation dialog|**book_details_screen.dart**|
|**Siti Maisarah Binti Abdul Aziz**|**2316456**|Add / Edit Book|Create and edit books, input fields, reading status selection, form validation|**book_form_screen.dart**|
|**Nur Alya Nabilah Binti Mustaffa Kamal**|**2310694**|Profile / About + Storage|Profile UI, reading statistics, app information, save/load books using shared_preferences, integration|**profile_screen.dart, book_storage.dart, main.dart**|
