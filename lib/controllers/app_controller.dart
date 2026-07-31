import 'package:flutter/foundation.dart';
import 'package:up2245302/models/area_of_interest.dart';
import 'package:up2245302/models/meeting_booking.dart';
import 'package:up2245302/models/project_idea.dart';
import 'package:up2245302/models/staff_profile.dart';
import 'package:up2245302/repositories/staff_repository.dart';

enum UserMode { student, staff }

// App data and rules.
class AppController extends ChangeNotifier {
  AppController(this._repository) : _profiles = _repository.getAll();

  final StaffRepository _repository;
  List<StaffProfile> _profiles;
  final List<MeetingBooking> _bookings = <MeetingBooking>[];
  final Set<String> _favouriteStaffIds = <String>{};

  UserMode _mode = UserMode.student;
  String _searchQuery = '';
  String? _selectedArea;
  String _currentStaffId = 'staff-1';
  String? _currentStudentName;
  String? _currentStudentEmail;

  UserMode get mode => _mode;
  String get searchQuery => _searchQuery;
  String? get selectedArea => _selectedArea;
  String get currentStaffId => _currentStaffId;
  String? get currentStudentName => _currentStudentName;
  String? get currentStudentEmail => _currentStudentEmail;
  List<StaffProfile> get profiles => List<StaffProfile>.unmodifiable(_profiles);
  List<MeetingBooking> get bookings =>
      List<MeetingBooking>.unmodifiable(_bookings);

  StaffProfile get currentStaff => profileById(_currentStaffId);

  List<MeetingBooking> get openBookings {
    final items = _bookings.where((booking) => booking.blocksTimeSlot).toList()
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));
    return List<MeetingBooking>.unmodifiable(items);
  }

  List<MeetingBooking> get activeBookings => openBookings;

  List<MeetingBooking> get currentStudentBookings {
    final email = _currentStudentEmail?.toLowerCase();
    if (email == null) return const <MeetingBooking>[];

    final items = _bookings
        .where((booking) => booking.studentEmail.toLowerCase() == email)
        .toList()
      ..sort((a, b) {
        final statusOrder =
            _bookingStatusOrder(a.status).compareTo(_bookingStatusOrder(b.status));
        return statusOrder != 0
            ? statusOrder
            : a.dateTime.compareTo(b.dateTime);
      });
    return List<MeetingBooking>.unmodifiable(items);
  }

  int currentStudentBookingCount(BookingStatus status) =>
      currentStudentBookings.where((booking) => booking.status == status).length;

  List<MeetingBooking> get currentStaffBookings {
    final items = _bookings
        .where((booking) => booking.staffId == _currentStaffId)
        .toList()
      ..sort((a, b) {
        final statusOrder =
            _bookingStatusOrder(a.status).compareTo(_bookingStatusOrder(b.status));
        return statusOrder != 0
            ? statusOrder
            : a.dateTime.compareTo(b.dateTime);
      });
    return List<MeetingBooking>.unmodifiable(items);
  }

  int currentStaffBookingCount(BookingStatus status) => _bookings
      .where(
        (booking) =>
            booking.staffId == _currentStaffId && booking.status == status,
      )
      .length;

  List<StaffProfile> get favouriteProfiles => _profiles
      .where((profile) => _favouriteStaffIds.contains(profile.id))
      .toList(growable: false);

  List<String> get allAreas {
    final areas = _profiles
        .expand((profile) => profile.areas)
        .map((area) => area.name)
        .toSet()
        .toList()
      ..sort();
    return areas;
  }

  // Searches staff and project text.
  List<StaffProfile> get filteredProfiles {
    final query = _searchQuery.trim().toLowerCase();
    return _profiles.where((profile) {
      final matchesArea = _selectedArea == null ||
          profile.areas.any((area) => area.name == _selectedArea);
      if (!matchesArea) return false;
      if (query.isEmpty) return true;

      final searchable = <String>[
        profile.name,
        profile.department,
        profile.bio,
        ...profile.areas.map((area) => '${area.name} ${area.description}'),
        ...profile.projectIdeas.map(
          (idea) => '${idea.title} ${idea.summary} ${idea.technologies.join(' ')}',
        ),
      ].join(' ').toLowerCase();

      return searchable.contains(query);
    }).toList(growable: false);
  }

  StaffProfile profileById(String id) {
    return _profiles.firstWhere((profile) => profile.id == id);
  }

  bool isFavourite(String staffId) => _favouriteStaffIds.contains(staffId);

  void setMode(UserMode mode) {
    if (_mode == mode) return;
    _mode = mode;
    notifyListeners();
  }

  void setCurrentStaff(String staffId) {
    if (_currentStaffId == staffId) return;
    profileById(staffId);
    _currentStaffId = staffId;
    notifyListeners();
  }

  void setSearchQuery(String value) {
    if (_searchQuery == value) return;
    _searchQuery = value;
    notifyListeners();
  }

  void setAreaFilter(String? area) {
    if (_selectedArea == area) return;
    _selectedArea = area;
    notifyListeners();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedArea = null;
    notifyListeners();
  }

  void toggleFavourite(String staffId) {
    if (!_favouriteStaffIds.add(staffId)) {
      _favouriteStaffIds.remove(staffId);
    }
    notifyListeners();
  }

  int bookedMeetingsForWeek(String staffId, DateTime date) {
    final start = _startOfWeek(date);
    final end = start.add(const Duration(days: 7));
    return _bookings.where((booking) {
      return booking.countsTowardsWeeklyLimit &&
          booking.staffId == staffId &&
          !booking.dateTime.isBefore(start) &&
          booking.dateTime.isBefore(end);
    }).length;
  }

  int remainingMeetingSlotsForWeek(String staffId, DateTime date) {
    final profile = profileById(staffId);
    final remaining =
        profile.weeklyMeetingLimit - bookedMeetingsForWeek(staffId, date);
    return remaining < 0 ? 0 : remaining;
  }

  bool isMeetingSlotTaken(String staffId, DateTime dateTime) {
    return _bookings.any(
      (booking) =>
          booking.blocksTimeSlot &&
          booking.staffId == staffId &&
          booking.dateTime.isAtSameMomentAs(dateTime),
    );
  }

  // Checks the booking rules.
  String? validateMeetingBooking({
    required String staffId,
    required String studentName,
    required String studentEmail,
    required String projectIdeaTitle,
    required DateTime dateTime,
    DateTime? now,
  }) {
    final profile = profileById(staffId);
    final currentTime = now ?? DateTime.now();
    final trimmedName = studentName.trim();
    final trimmedEmail = studentEmail.trim();

    if (trimmedName.length < 2) {
      return 'Enter the student name.';
    }
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(trimmedEmail)) {
      return 'Enter a valid student email address.';
    }
    if (projectIdeaTitle.trim().isEmpty) {
      return 'Choose a project idea or select “Own project idea”.';
    }
    if (!profile.isAcceptingStudents) {
      return '${profile.name} has reached the supervision capacity.';
    }
    if (!dateTime.isAfter(currentTime.add(const Duration(minutes: 30)))) {
      return 'Choose a future time at least 30 minutes from now.';
    }
    if (dateTime.isAfter(currentTime.add(const Duration(days: 60)))) {
      return 'Bookings can only be made up to 60 days in advance.';
    }
    if (dateTime.weekday == DateTime.saturday ||
        dateTime.weekday == DateTime.sunday) {
      return 'Meetings can only be booked Monday to Friday.';
    }
    final validMinute = dateTime.minute == 0 || dateTime.minute == 30;
    final withinHours = dateTime.hour >= 9 &&
        (dateTime.hour < 17 ||
            (dateTime.hour == 17 && dateTime.minute == 0));
    if (!validMinute || !withinHours) {
      return 'Choose a 30-minute slot between 09:00 and 17:00.';
    }
    if (bookedMeetingsForWeek(staffId, dateTime) >=
        profile.weeklyMeetingLimit) {
      return '${profile.name} has reached the weekly meeting capacity.';
    }
    if (isMeetingSlotTaken(staffId, dateTime)) {
      return 'This time is already booked. Choose another slot.';
    }

    final sameStudentAlreadyBooked = _bookings.any((booking) {
      if (!booking.countsTowardsWeeklyLimit ||
          booking.staffId != staffId) {
        return false;
      }
      if (booking.studentEmail.toLowerCase() != trimmedEmail.toLowerCase()) {
        return false;
      }
      final weekStart = _startOfWeek(dateTime);
      final weekEnd = weekStart.add(const Duration(days: 7));
      return !booking.dateTime.isBefore(weekStart) &&
          booking.dateTime.isBefore(weekEnd);
    });
    if (sameStudentAlreadyBooked) {
      return 'You already have a meeting with this supervisor in that week.';
    }

    return null;
  }

  String? bookMeeting({
    required String staffId,
    required String studentName,
    required String studentEmail,
    required String projectIdeaTitle,
    required DateTime dateTime,
    DateTime? now,
  }) {
    final error = validateMeetingBooking(
      staffId: staffId,
      studentName: studentName,
      studentEmail: studentEmail,
      projectIdeaTitle: projectIdeaTitle,
      dateTime: dateTime,
      now: now,
    );
    if (error != null) return error;

    final profile = profileById(staffId);
    final cleanStudentName = studentName.trim();
    final cleanStudentEmail = studentEmail.trim();
    _bookings.add(
      MeetingBooking(
        id: _newId('booking'),
        staffId: profile.id,
        staffName: profile.name,
        studentName: cleanStudentName,
        studentEmail: cleanStudentEmail,
        projectIdeaTitle: projectIdeaTitle.trim(),
        dateTime: dateTime,
      ),
    );
    _currentStudentName = cleanStudentName;
    _currentStudentEmail = cleanStudentEmail;
    notifyListeners();
    return null;
  }

  void updateBookingStatus(String bookingId, BookingStatus status) {
    final index = _bookings.indexWhere((booking) => booking.id == bookingId);
    if (index == -1 || _bookings[index].status == status) return;
    _bookings[index] = _bookings[index].copyWith(status: status);
    notifyListeners();
  }

  void updateStaffLimits({
    required int supervisionCapacity,
    required int currentSupervisees,
  }) {
    if (supervisionCapacity < 1 || supervisionCapacity > 20) {
      throw ArgumentError.value(
        supervisionCapacity,
        'supervisionCapacity',
        'The supervision capacity must be between 1 and 20.',
      );
    }
    if (currentSupervisees < 0 || currentSupervisees > supervisionCapacity) {
      throw ArgumentError.value(
        currentSupervisees,
        'currentSupervisees',
        'Current supervisees must be between 0 and the capacity.',
      );
    }

    _replaceProfile(
      currentStaff.copyWith(
        supervisionCapacity: supervisionCapacity,
        currentSupervisees: currentSupervisees,
      ),
    );
  }

  void addArea(String name, String description) {
    final profile = currentStaff;
    final area = AreaOfInterest(
      id: _newId('area'),
      name: name.trim(),
      description: description.trim(),
    );
    _replaceProfile(profile.copyWith(areas: [...profile.areas, area]));
  }

  void updateArea(AreaOfInterest updatedArea) {
    final profile = currentStaff;
    final updatedAreas = profile.areas
        .map((area) => area.id == updatedArea.id ? updatedArea : area)
        .toList(growable: false);
    _replaceProfile(profile.copyWith(areas: updatedAreas));
  }

  void deleteArea(String areaId) {
    final profile = currentStaff;
    _replaceProfile(
      profile.copyWith(
        areas: profile.areas.where((area) => area.id != areaId).toList(),
      ),
    );
  }

  void addProjectIdea({
    required String title,
    required String summary,
    required String difficulty,
    required List<String> technologies,
    required bool isAvailable,
  }) {
    final profile = currentStaff;
    final idea = ProjectIdea(
      id: _newId('idea'),
      title: title.trim(),
      summary: summary.trim(),
      difficulty: difficulty,
      technologies: technologies,
      isAvailable: isAvailable,
    );
    _replaceProfile(
      profile.copyWith(projectIdeas: [...profile.projectIdeas, idea]),
    );
  }

  void updateProjectIdea(ProjectIdea updatedIdea) {
    final profile = currentStaff;
    final updatedIdeas = profile.projectIdeas
        .map((idea) => idea.id == updatedIdea.id ? updatedIdea : idea)
        .toList(growable: false);
    _replaceProfile(profile.copyWith(projectIdeas: updatedIdeas));
  }

  void deleteProjectIdea(String ideaId) {
    final profile = currentStaff;
    _replaceProfile(
      profile.copyWith(
        projectIdeas:
            profile.projectIdeas.where((idea) => idea.id != ideaId).toList(),
      ),
    );
  }

  // Saves the updated profile.
  void _replaceProfile(StaffProfile updatedProfile) {
    _profiles = _profiles
        .map((profile) =>
            profile.id == updatedProfile.id ? updatedProfile : profile)
        .toList(growable: false);
    _repository.saveAll(_profiles);
    notifyListeners();
  }

  int _bookingStatusOrder(BookingStatus status) {
    switch (status) {
      case BookingStatus.pending:
        return 0;
      case BookingStatus.confirmed:
        return 1;
      case BookingStatus.completed:
        return 2;
      case BookingStatus.rejected:
        return 3;
    }
  }

  DateTime _startOfWeek(DateTime date) {
    final day = DateTime(date.year, date.month, date.day);
    return day.subtract(Duration(days: day.weekday - DateTime.monday));
  }

  String _newId(String prefix) =>
      '$prefix-${DateTime.now().microsecondsSinceEpoch}';
}
