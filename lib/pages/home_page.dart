import 'package:flutter/material.dart';
import 'package:tasks/model/to_do_entity.dart';
import 'package:tasks/widgets/no_todo.dart';
import 'package:tasks/widgets/todo_view.dart';
import 'package:tasks/widgets/add_todo.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    required this.light,
    required this.onLightChanged,
  });

  final bool light;
  final void Function() onLightChanged;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final String mainTitle = "혜린's Tasks";

  List<ToDoEntity> list = []; // list = ToDoEntity 객체들로 이루어진 리스트

  late bool empty = list.isEmpty;
  void onEmptyChanged(bool newEmpty) {
    // 빈 리스트 여부 확인 후 HomePage rebuild
    setState(() => empty = newEmpty);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Text(mainTitle),
        actions: [
          // 라이트/다크 테마 변경 버튼
          IconButton(
            onPressed: widget.onLightChanged,
            icon: widget.light
                ? Icon(Icons.lightbulb)
                : Icon(Icons.lightbulb_outlined),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            empty ? NoToDo(mainTitle) : ToDoView(list, empty, onEmptyChanged),
            AddToDo(list, empty, onEmptyChanged),
          ],
        ),
      ),
    );
  }
}
