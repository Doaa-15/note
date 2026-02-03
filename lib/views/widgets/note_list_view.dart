import 'package:flutter/material.dart';
import 'package:node/app_database.dart';
import 'package:node/node_class.dart';
import 'package:node/views/widgets/custom_note_item.dart';

class NoteListView extends StatelessWidget {
  const NoteListView({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: NoteDatabase.getInstance(), // نجيب الداتابيز الأول
      builder: (context, AsyncSnapshot dbSnapshot) {
        if (!dbSnapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final db = dbSnapshot.data!;

        return StreamBuilder<List<NoteModel>>(
          stream: db.noteDao.getAllNotes(), // بعد ما الداتابيز تجهز
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final notes = snapshot.data!;

            if (notes.isEmpty) {
              return const Center(child: Text("No notes yet"));
            }

            return ListView.builder(
              itemCount: notes.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: NoteItem(note: notes[index]),
                );
              },
            );
          },
        );
      },
    );
  }
}
