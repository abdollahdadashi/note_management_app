# Note Management App

A simple app to create notes using Flutter and Provider.

## Description
Users can create, edit, and delete notes within categories.  
Each note can be either **Draft** or **Completed**.  

## Features
- Create and delete categories
- Create, edit, and delete notes
- Status system: draft / completed
- Uses Provider for state management
- Data stored temporarily in memory (no database)

## Folder Structure
```
lib/
│
├── core/
│   ├── models/
│   │   ├── category_model.dart
│   │   └── note_model.dart
│   └── theme_data.dart
│
├── pages/
│   ├── add_edit_note.dart
│   ├── home_page.dart
│   └── note_list_page.dart
│
├── providers/
│   ├── category_provider.dart
│   └── note_provider.dart
│
├── widgets/
│   ├── category_list_tile.dart
│   └── note_list_tile.dart
│
└── main.dart

```

## State Management
The app uses two main providers:
- **CategoryProvider**: manages categories
- **NoteProvider**: manages notes and their CRUD operations

---

## 📱 Screenshots

### 🗂️ Category List (Empty)
![Category List Empty](screenshots/category_list_empty.png)

### 🗂️ Category List (With Categories)
![Category List](screenshots/category_list_not_empty.png)

### 📝 Note List (Empty)
![Note List Empty](screenshots/note_list_empty.png)

### 📝 Note List (With Notes)
![Note List](screenshots/note_list_not_empty.png)

### ✏️ Add / Edit Note
![Add Edit Note](screenshots/add_edit_note.png)

---

## How to Run
1. Clone or download the project  
2. Run `flutter pub get`  
3. Start the app with `flutter run`

## Unit Tests
This project includes basic unit tests for providers.

To run tests:
```
flutter test
```

## Author
Developed by Abdollah Dadashi