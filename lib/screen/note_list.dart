import 'package:flutter/material.dart';
import 'package:sqlflite/models/note.dart';
import 'package:sqlflite/utils/database_helper.dart';
import 'note_detail.dart';

class NoteList extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => NoteListState();
}

class NoteListState extends State<NoteList> {
  List<Note> noteList = [];
  int count = 0;
  DatabaseHelper databaseHelper = DatabaseHelper();

  @override
  void initState() {
    super.initState();
    updateListView();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Notes"),backgroundColor:Colors.deepPurple,),
      body: getNoteListView(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          navigateToDetail(Note('', '', 2), "Add Note");
        },
        child: Icon(Icons.add),
      ),
    );
  }

  ListView getNoteListView() {
    return ListView.builder(
      itemCount: count,
      itemBuilder: (context, pos) {
        final note = noteList[pos];

        return Card(
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: getPriorityColor(note.priority),
              child: getPriorityIcon(note.priority),
            ),
            title: Text(note.title),
            subtitle: Text(note.date),
            trailing: IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () => _delete(note),
            ),
            onTap: () => navigateToDetail(note, "Edit Note"),
          ),
        );
      },
    );
  }

  Color getPriorityColor(int p) => p == 1 ? Colors.red : Colors.yellow;
  Icon getPriorityIcon(int p) =>
      p == 1 ? Icon(Icons.arrow_upward) : Icon(Icons.arrow_right);

  void _delete(Note note) async {
    await databaseHelper.deleteNote(note.id);
    updateListView();

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("Note Deleted")));
  }

  void navigateToDetail(Note note, String title) async {
    bool? result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => NoteDetail(note, title),
      ),
    );

    if (result == true) updateListView();
  }

  void updateListView() async {
    List<Note> list = await databaseHelper.getNoteList();
    setState(() {
      noteList = list;
      count = list.length;
    });
  }
}
