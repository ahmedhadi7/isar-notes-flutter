import 'package:flutter/foundation.dart';
import 'package:isar/isar.dart';
import 'package:isarnote/models/note.dart';
import 'package:path_provider/path_provider.dart';

class NoteDatabase extends ChangeNotifier {
  static late Isar isar;

  //initilze database
 Future<void> initialize() async {
  if (kIsWeb) {
    // Web: لا تستخدم path_provider
    isar = await Isar.open(
      [NoteSchema], directory: '',
    );
  } else {
    // Mobile / Desktop
    final dir = await getApplicationDocumentsDirectory();

    isar = await Isar.open(
      [NoteSchema],
      directory: dir.path,
    );
  }
}
  //list of all notes
  final List<Note> currentNotes = [];

  //create a note and save it to database
  Future<void> addNote(String textFromUser) async {
    //create a note object
    final newNote = Note()..text = textFromUser;
    //save the note to the database
    await isar.writeTxn(() => isar.notes.put(newNote));

    //reread
    fetchNotes();
  }

  //read - notes from db
  Future<void> fetchNotes() async {
    List<Note> fetchedNotes = await isar.notes.where().findAll();
    currentNotes.clear();
    currentNotes.addAll(fetchedNotes);
    notifyListeners();
  }

  //update a note in db
  Future<void> updateNote(Note note, String newText) async {
    final existingNote = await isar.notes.get(note.id);
    if (existingNote != null) {
      existingNote.text = newText;
      await isar.writeTxn(() => isar.notes.put(existingNote));
      fetchNotes();
    }
  }

  //delete
  Future<void> deleteNote(Note note) async {
    await isar.writeTxn(() => isar.notes.delete(note.id));
    await fetchNotes();
  }
}
