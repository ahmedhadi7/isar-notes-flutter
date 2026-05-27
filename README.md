# 📝 Isar Notes App — Flutter

A clean and minimal **Flutter Notes application** built with **Isar** local database and **Provider** state management. Users can create, read, update, and delete notes — all saved locally on the device.

---

## 📱 Screenshots

> _Coming soon_

---

## ✨ Features

- ➕ **Create Notes** — Add new notes via a dialog box
- 📖 **Read Notes** — View all saved notes in a list
- ✏️ **Update Notes** — Edit existing notes
- 🗑️ **Delete Notes** — Remove notes with confirmation dialog
- 💾 **Local Storage** — Notes saved locally using Isar database
- ⚡ **Real-time UI** — List updates instantly using Provider + ChangeNotifier

---

## 🛠️ Tech Stack

| Technology | Usage |
|------------|-------|
| Flutter | UI Framework |
| Dart | Programming Language |
| Isar | Local NoSQL Database |
| Provider | State Management |
| path_provider | Get device storage path |

---

## 📁 Project Structure

```
lib/
├── main.dart                    # App entry point + Isar init + Provider setup
├── models/
│   ├── note.dart                # Note data model (@Collection)
│   ├── note.g.dart              # Auto-generated Isar schema (do not edit)
│   ├── isar_service.dart        # Isar database initialization
│   ├── note_database.dart       # NoteDatabase ChangeNotifier (CRUD)
│   └── noterepo.dart            # NoteRepo ChangeNotifier (uses IsarService)
└── pages/
    └── notes_page.dart          # Main screen — notes list + CRUD dialogs
```

---

## 🗄️ Database Structure (Isar)

```
Isar Local DB
└── Note (Collection)
    └── {id} (auto-increment)
        ├── id: int          ← auto-generated
        ├── text: String     ← note title/text
        ├── content: String  ← note body
        └── createdAt: DateTime
```

---

## ⚙️ How It Works

### Initialization
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await IsarService.init();    // open Isar database
  runApp(
    ChangeNotifierProvider(
      create: (_) => NoteRepo(),
      child: MyApp(),
    ),
  );
}
```

### Platform Detection
```dart
if (kIsWeb) {
  isar = await Isar.open([NoteSchema], directory: '');
} else {
  final dir = await getApplicationDocumentsDirectory();
  isar = await Isar.open([NoteSchema], directory: dir.path);
}
```

### CRUD Operations
```dart
// Create
await isar.writeTxn(() => isar.notes.put(newNote));

// Read
List<Note> notes = await isar.notes.where().findAll();

// Update
await isar.writeTxn(() => isar.notes.put(existingNote));

// Delete
await isar.writeTxn(() => isar.notes.delete(note.id));
```

---

## ⚠️ Important Note — Web Support

**Isar 3.x does NOT support Flutter Web.**
To run on web, use **Isar 2.5.0** or switch to **Hive**.

Supported platforms:
- ✅ Android
- ✅ iOS
- ✅ Windows
- ✅ macOS
- ✅ Linux
- ❌ Web (Isar 3.x)

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK `>=3.0.0`
- Dart SDK

### Installation

**1. Clone the repository**
```bash
git clone https://github.com/ahmedhadi7/isar-notes-flutter.git
cd isar-notes-flutter
```

**2. Install dependencies**
```bash
flutter pub get
```

**3. Generate Isar schema** (if note.g.dart is missing)
```bash
dart run build_runner build --delete-conflicting-outputs
```

**4. Run the app**
```bash
# Mobile
flutter run -d android

# Windows
flutter run -d windows
```

---

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  isar: ^3.1.0
  isar_flutter_libs: ^3.1.0
  path_provider: ^2.0.0
  provider: ^6.0.0

dev_dependencies:
  isar_generator: ^3.1.0
  build_runner: ^2.0.0
```

---

## 🔮 Future Improvements

- [ ] Add note title & content fields
- [ ] Search & filter notes
- [ ] Dark mode support
- [ ] Note categories / tags
- [ ] Migrate to Isar web support when available
- [ ] Sort by date created

---

## 👨‍💻 Author

**Ahmed Hadi**
- GitHub: [@ahmedhadi7](https://github.com/ahmedhadi7)

---

## 📄 License

This project is licensed under the [MIT License](LICENSE).