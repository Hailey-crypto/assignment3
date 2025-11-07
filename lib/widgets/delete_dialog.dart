import 'package:flutter/cupertino.dart';
import 'package:tasks/model/to_do_entity.dart';

deleteDialog({
  required BuildContext context,
  required List<ToDoEntity> list,
  required String title,
  required int index,
  required void Function() onDeleted,
}) {
  return showCupertinoDialog(
    context: context,
    builder: (context) {
      return CupertinoAlertDialog(
        title: Text(title),
        content: Text('삭제 하시겠습니까?'),
        actions: [
          CupertinoDialogAction(
            isDefaultAction: false,
            onPressed: () => Navigator.pop(context),
            child: Text('취소'),
          ),
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () => deleteToDo(context, list, index, onDeleted),
            child: Text('확인'),
          ),
        ],
      );
    },
  );
}

// todo 를 삭제하는 함수
deleteToDo(context, list, index, onDelete) {
  list.removeAt(index);
  Navigator.pop(context);
  onDelete();
}
