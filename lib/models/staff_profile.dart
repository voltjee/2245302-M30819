import 'package:up2245302/models/area_of_interest.dart';
import 'package:up2245302/models/project_idea.dart';

// Staff profile data.
class StaffProfile {
  const StaffProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.department,
    required this.officeLocation,
    required this.bio,
    required this.areas,
    required this.projectIdeas,
    required this.supervisionCapacity,
    required this.currentSupervisees,
  });

  final String id;
  final String name;
  final String email;
  final String department;
  final String officeLocation;
  final String bio;
  final List<AreaOfInterest> areas;
  final List<ProjectIdea> projectIdeas;

  // Shared student and meeting capacity.
  final int supervisionCapacity;

  int get weeklyMeetingLimit => supervisionCapacity;

  // Current student count.
  final int currentSupervisees;

  int get availableProjectCount =>
      projectIdeas.where((idea) => idea.isAvailable).length;

  int get remainingSupervisionPlaces {
    final remaining = supervisionCapacity - currentSupervisees;
    return remaining < 0 ? 0 : remaining;
  }

  bool get isAcceptingStudents => remainingSupervisionPlaces > 0;

  String get initials {
    final parts = name
        .replaceAll(RegExp(r'^(Dr|Prof)\.?\s+'), '')
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  StaffProfile copyWith({
    String? id,
    String? name,
    String? email,
    String? department,
    String? officeLocation,
    String? bio,
    List<AreaOfInterest>? areas,
    List<ProjectIdea>? projectIdeas,
    int? supervisionCapacity,
    int? currentSupervisees,
  }) {
    return StaffProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      department: department ?? this.department,
      officeLocation: officeLocation ?? this.officeLocation,
      bio: bio ?? this.bio,
      areas: areas ?? this.areas,
      projectIdeas: projectIdeas ?? this.projectIdeas,
      supervisionCapacity: supervisionCapacity ?? this.supervisionCapacity,
      currentSupervisees: currentSupervisees ?? this.currentSupervisees,
    );
  }
}
