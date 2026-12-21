enum Relationship {
  family('Family'),
  friend('Friend');

  const Relationship(this.label);

  final String label;
}

class Contact {
  const Contact({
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
