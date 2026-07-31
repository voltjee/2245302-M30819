// Project idea data.
class ProjectIdea {
  const ProjectIdea({
    required this.id,
    required this.title,
    required this.summary,
    required this.difficulty,
    required this.technologies,
    this.isAvailable = true,
  });

  final String id;
  final String title;
  final String summary;
  final String difficulty;
  final List<String> technologies;
  final bool isAvailable;

  ProjectIdea copyWith({
    String? id,
    String? title,
    String? summary,
    String? difficulty,
    List<String>? technologies,
    bool? isAvailable,
  }) {
    return ProjectIdea(
      id: id ?? this.id,
      title: title ?? this.title,
      summary: summary ?? this.summary,
      difficulty: difficulty ?? this.difficulty,
      technologies: technologies ?? this.technologies,
      isAvailable: isAvailable ?? this.isAvailable,
    );
  }
}
