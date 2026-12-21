import 'package:flutter/foundation.dart';

enum Relationship {
  family('Family'),
  friend('Friend');

  new(this.label);

  final String label;
}

@immutable
class Contact {
  const new({
    required this.name,
    required this.age,
    required this.relationship,
    required this.phoneNumber,
  });

  final String name;
  final int age;
  final Relationship relationship;
  final String phoneNumber;
}
