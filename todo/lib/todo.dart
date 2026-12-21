import 'package:flutter/foundation.dart';

@immutable
class Todo {
  const new({required this.name, required this.created, this.done = false});

  final String name;
  final DateTime created;
  final bool done;

  Todo toggleDone() => Todo(name: name, created: created, done: !done);
}
