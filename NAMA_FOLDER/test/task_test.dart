import 'package:flutter_test/flutter_test.dart';
import 'package:task_manager/models/task.dart';

void main() {
  test('Task toMap & fromMap konsisten', () {
    final t = Task(title: 'Belajar', ownerId: 'u1', description: 'Flutter');
    final back = Task.fromMap('id1', t.toMap());

    expect(back.id, 'id1');
    expect(back.title, 'Belajar');
    expect(back.ownerId, 'u1');
    expect(back.isDone, false);
  });

  test('fromMap memakai nilai default jika field kosong', () {
    final t = Task.fromMap('x', {});
    expect(t.title, '');
    expect(t.isDone, false);
  });
}