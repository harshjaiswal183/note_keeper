import 'package:flutter/material.dart';
import '../models/note.dart';
import '../utils/database_helper.dart';

class NoteDetail extends StatefulWidget {
  final Note note;
  final String title;

  NoteDetail(this.note, this.title);

  @override
  State<StatefulWidget> createState() => NoteDetailState();
}

class NoteDetailState extends State<NoteDetail> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();
  DatabaseHelper helper = DatabaseHelper();

  @override
  void initState() {
    super.initState();
    titleController.text = widget.note.title;
    descController.text = widget.note.description;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)
        ,backgroundColor: Colors.deepPurple,),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(labelText: "Title"),
            ),
            TextField(
              controller: descController,
              decoration: InputDecoration(labelText: "Description"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Save"),
              onPressed: _save,
            ),
          ],
        ),
      ),
    );
  }

  void _save() async {
    widget.note.title = titleController.text;
    widget.note.description = descController.text;
    widget.note.date = DateTime.now().toString().substring(0, 16);

    if (widget.note.id == null) {
      await helper.insertNote(widget.note);
    } else {
      await helper.updateNote(widget.note);
    }

    Navigator.pop(context, true);
  }
}
