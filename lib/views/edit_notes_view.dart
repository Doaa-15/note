import 'package:flutter/material.dart';
import 'package:node/node_class.dart';
import 'package:node/views/widgets/edit_view_body.dart';

class EditNotesView extends StatelessWidget {
  const EditNotesView({super.key, required this.note});

  final NoteModel note; // 👈 خزنه كـ field

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: EditNotesView(note: note), // 👈 خلي الجسم يروح للـ Body الصح
    );
  }
}
