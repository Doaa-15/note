import 'package:flutter/material.dart';
import 'package:node/app_database.dart';
import 'package:node/node_class.dart';
import 'package:node/views/widgets/custom_bottom.dart';
import 'package:node/views/widgets/custom_text_field.dart';

class AddNoteBottomSheet extends StatefulWidget {
  const AddNoteBottomSheet({super.key});

  @override
  State<AddNoteBottomSheet> createState() => _AddNoteBottomSheetState();
}

class _AddNoteBottomSheetState extends State<AddNoteBottomSheet> {
  final titleController = TextEditingController();
  final contentController = TextEditingController();
  bool useLocation = false;

  Future<void> saveNote() async {
    if (titleController.text.isEmpty || contentController.text.isEmpty) return;

    final db = await NoteDatabase.getInstance(); // 👈 الصح

    final note = NoteModel(
      title: titleController.text,
      content: contentController.text,
      date: DateTime.now().toString(),
      location: useLocation ? "User Location" : null,
    );

    await db.noteDao.insertNote(note); // 👈 استخدمي db
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 32),
            CustomTextField(hint: 'Note Title', controller: titleController),
            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Checkbox(
                  value: useLocation,
                  onChanged: (v) => setState(() => useLocation = v!),
                ),
                const Text('Use location'),
              ],
            ),

            const SizedBox(height: 16),
            CustomTextField(
              hint: 'Content',
              maxLines: 5,
              controller: contentController,
            ),
            const SizedBox(height: 32),
            CustomBottom(onTap: saveNote),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
