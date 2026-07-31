// Interest data.
class AreaOfInterest {
  const AreaOfInterest({
    required this.id,
    required this.name,
    required this.description,
  });

  final String id;
  final String name;
  final String description;

  AreaOfInterest copyWith({
    String? id,
    String? name,
    String? description,
  }) {
    return AreaOfInterest(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
    );
  }
}
