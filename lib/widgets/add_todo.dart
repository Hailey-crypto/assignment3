import 'package:flutter/material.dart' hide BottomSheet;
import 'package:tasks/model/to_do_entity.dart';
import 'package:tasks/widgets/bottom_sheet.dart';

class AddToDo extends StatelessWidget {
  const AddToDo(this.list, this.empty, this.onEmptyChanged, {super.key});

  final List<ToDoEntity> list;
  final bool empty;
  final void Function(bool empty) onEmptyChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20),
      child: SizedBox(
        width: double.infinity,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            FloatingActionButton(
              onPressed: () => addToDo(context, list, empty, onEmptyChanged),
              child: Icon(Icons.add, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

// BottomSheet 를 화면에 띄워주는 함수
addToDo(context, list, empty, onEmptyChanged) {
  return showModalBottomSheet(
    isScrollControlled: true,
    context: context,
    builder: (context) => BottomSheet(list, empty, onEmptyChanged),
  );
}
