import 'package:flutter/material.dart';
import 'package:node/app_database.dart';
import 'package:node/node_class.dart';
import 'package:node/views/edit_notes_view.dart';

class NoteItem extends StatelessWidget {
  const NoteItem({super.key, required this.note});

  final NoteModel note; // 👈 استقبلنا النوت هنا

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => EditNotesView(note: note),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                note.title,
                style: const TextStyle(fontSize: 22),
              ),
              subtitle: Text(note.content),
              trailing: IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () async {
                  final db = await NoteDatabase.getInstance();
                  await db.noteDao.deleteNote(note);
                },
              ),
            ),
            Text(
              note.date,
              style: const TextStyle(color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}
