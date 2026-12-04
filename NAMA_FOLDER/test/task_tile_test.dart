import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task_manager/models/task.dart';
import 'package:task_manager/widgets/task_tile.dart';

void main() {
  testWidgets('TaskTile menampilkan judul dan memanggil callback',
      (tester) async {
    bool toggled = false, deleted = false;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: TaskTile(
          task: Task(title: 'Tugas A', ownerId: 'u1'),
          onToggle: () => toggled = true,
          onDelete: () => deleted = true,
        ),
      ),
    ));

    expect(find.text('Tugas A'), findsOneWidget);

    await tester.tap(find.byType(Checkbox));
    expect(toggled, true);

    await tester.tap(find.byIcon(Icons.delete_outline));
    expect(deleted, true);
  });
}