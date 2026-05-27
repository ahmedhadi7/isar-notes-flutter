import 'package:flutter/material.dart';
import 'package:isarnote/models/note.dart';
import 'package:isarnote/models/noterepo.dart';
import 'package:provider/provider.dart';

class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
  final textController = TextEditingController();
  @override
  void initState() {
    super.initState();
    readNotes();
  }

  //create a node
  void createNote() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: TextField(
          controller: textController,
          decoration: InputDecoration(hintText: 'Enter note text'),
        ),
        title: Text('Create Note'),
        actions: [
          MaterialButton(
            onPressed: () {
              //add to db
              context.read<NoteRepo>().addNote(textController.text);
              //pop dialog box
              Navigator.pop(context);
              textController.clear();
            },
            child: const Text('Create'),
          ),
        ],
      ),
    );
  }

  //read notes
  void readNotes() {
    context.read<NoteRepo>().fetchNotes();
  }

  //update note
  void updateNote(Note note) {
    //pre-fill the current note text
    textController.text = note.text;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: TextField(
          controller: textController,
          decoration: InputDecoration(hintText: 'Enter new note text'),
        ),
        title: Text('Update Note'),
        actions: [
          MaterialButton(
            onPressed: () {
              //update in db
              context.read<NoteRepo>().updateNote(note, textController.text);
              //pop dialog box
              Navigator.pop(context);
              textController.clear();
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  //delete note
  void deleteNote(Note note) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Note'),
        content: Text('Are you sure you want to delete this note?'),
        actions: [
          MaterialButton(
            onPressed: () {
              //delete from db
              context.read<NoteRepo>().deleteNote(note);
              //pop dialog box
              Navigator.pop(context);
            },
            child: const Text('Delete'),
          ),
          MaterialButton(
            onPressed: () {
              //just pop dialog box
              Navigator.pop(context);
            },
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    //note database
    final noteRepo = context.watch<NoteRepo>();
    //current notes
    List<Note> currentNotes = noteRepo.currentNotes;

    return Scaffold(
      appBar: AppBar(title: Text('Notes')),
      floatingActionButton: FloatingActionButton(
        onPressed: createNote,
        child: Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: currentNotes.length,
        itemBuilder: (context, index) {
          //individual note
          final note = currentNotes[index];
          //list tile for each note
          return ListTile(
            title: Text(note.text),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.edit),
                  onPressed: () => updateNote(note),
                ),
                IconButton(
                  icon: Icon(Icons.delete),
                  onPressed: () => deleteNote(note),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
