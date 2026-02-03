import 'package:flutter/material.dart';
import 'package:node/views/widgets/add_note_bottom_sheet.dart';
import 'package:node/views/widgets/notes_view_body.dart';


class NotesView extends StatelessWidget {
  const NotesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        onPressed: (){
          showModalBottomSheet(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(16)
            ),
              context: context, builder: (context){
            return AddNoteBottomSheet();
          });
        },
        child: Icon(Icons.add),
      ),
     body: NotesViewBody(),
    );
  }
}
