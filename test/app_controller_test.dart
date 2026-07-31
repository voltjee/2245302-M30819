import 'package:flutter_test/flutter_test.dart';
import 'package:up2245302/controllers/app_controller.dart';
import 'package:up2245302/data/seed_data.dart';
import 'package:up2245302/models/meeting_booking.dart';
import 'package:up2245302/repositories/in_memory_staff_repository.dart';

void main() {
  group('AppController', () {
    late AppController controller;

    setUp(() {
      controller = AppController(
        InMemoryStaffRepository(initialProfiles: SeedData.profiles),
      );
    });

    test('sample capacities are valid and linked', () {
      expect(
        SeedData.profiles.every(
          (profile) =>
              profile.remainingSupervisionPlaces >= 1 &&
              profile.weeklyMeetingLimit == profile.supervisionCapacity,
        ),
        isTrue,
      );
    });

    test('search matches staff areas and project technologies', () {
      controller.setSearchQuery('graph');
      expect(controller.filteredProfiles, hasLength(1));
      expect(controller.filteredProfiles.single.name, 'Dr Liam Chen');

      controller.setSearchQuery('FastAPI');
      expect(controller.filteredProfiles, hasLength(1));
      expect(controller.filteredProfiles.single.name, 'Prof Daniel Green');
    });

    test('area filter returns only matching staff profiles', () {
      controller.setAreaFilter('Accessibility');
      expect(controller.filteredProfiles, hasLength(1));
      expect(controller.filteredProfiles.single.name, 'Dr Sofia Ahmed');
    });

    test('favourites can be added and removed', () {
      expect(controller.favouriteProfiles, isEmpty);

      controller.toggleFavourite('staff-2');
      expect(controller.isFavourite('staff-2'), isTrue);
      expect(controller.favouriteProfiles.single.id, 'staff-2');

      controller.toggleFavourite('staff-2');
      expect(controller.isFavourite('staff-2'), isFalse);
      expect(controller.favouriteProfiles, isEmpty);
    });

    test('staff can add, update, and delete an area', () {
      final originalCount = controller.currentStaff.areas.length;

      controller.addArea(
        'Mobile Development',
        'Cross-platform application design and implementation.',
      );
      expect(controller.currentStaff.areas, hasLength(originalCount + 1));

      final added = controller.currentStaff.areas.last;
      controller.updateArea(added.copyWith(name: 'Mobile Computing'));
      expect(controller.currentStaff.areas.last.name, 'Mobile Computing');

      controller.deleteArea(added.id);
      expect(controller.currentStaff.areas, hasLength(originalCount));
    });

    test('student can book an available project discussion slot', () {
      final bookingTime = DateTime(2026, 8, 4, 10, 0);
      final error = controller.bookMeeting(
        staffId: 'staff-1',
        studentName: 'Alex Student',
        studentEmail: 'alex@example.com',
        projectIdeaTitle: 'Own project idea',
        dateTime: bookingTime,
        now: DateTime(2026, 8, 3, 8, 0),
      );

      expect(error, isNull);
      expect(controller.activeBookings, hasLength(1));
      expect(controller.activeBookings.single.studentName, 'Alex Student');
      expect(controller.activeBookings.single.status, BookingStatus.pending);
    });

    test('student dashboard uses the latest successful booking', () {
      final bookingTime = DateTime(2026, 8, 4, 10, 0);
      final error = controller.bookMeeting(
        staffId: 'staff-1',
        studentName: 'Dashboard Student',
        studentEmail: 'dashboard@example.com',
        projectIdeaTitle: 'Own project idea',
        dateTime: bookingTime,
        now: DateTime(2026, 8, 3, 8, 0),
      );

      expect(error, isNull);
      expect(controller.currentStudentName, 'Dashboard Student');
      expect(controller.currentStudentEmail, 'dashboard@example.com');
      expect(controller.currentStudentBookings, hasLength(1));
      expect(
        controller.currentStudentBookingCount(BookingStatus.pending),
        1,
      );
    });

    test('staff can change a meeting between all supported statuses', () {
      final bookingTime = DateTime(2026, 8, 4, 10, 0);
      expect(
        controller.bookMeeting(
          staffId: 'staff-1',
          studentName: 'Status Student',
          studentEmail: 'status@example.com',
          projectIdeaTitle: 'Own project idea',
          dateTime: bookingTime,
          now: DateTime(2026, 8, 3, 8, 0),
        ),
        isNull,
      );

      final bookingId = controller.bookings.single.id;
      expect(controller.bookings.single.status, BookingStatus.pending);
      expect(controller.currentStaffBookingCount(BookingStatus.pending), 1);

      controller.updateBookingStatus(bookingId, BookingStatus.confirmed);
      expect(controller.bookings.single.status, BookingStatus.confirmed);
      expect(controller.activeBookings, hasLength(1));

      controller.updateBookingStatus(bookingId, BookingStatus.completed);
      expect(controller.bookings.single.status, BookingStatus.completed);
      expect(controller.activeBookings, isEmpty);
      expect(controller.currentStaffBookings.single.status, BookingStatus.completed);

      controller.updateBookingStatus(bookingId, BookingStatus.pending);
      expect(controller.bookings.single.status, BookingStatus.pending);
      expect(controller.activeBookings, hasLength(1));

      controller.updateBookingStatus(bookingId, BookingStatus.rejected);
      expect(controller.bookings.single.status, BookingStatus.rejected);
      expect(controller.activeBookings, isEmpty);
      expect(controller.bookedMeetingsForWeek('staff-1', bookingTime), 0);

      final replacementError = controller.bookMeeting(
        staffId: 'staff-1',
        studentName: 'Replacement Student',
        studentEmail: 'replacement@example.com',
        projectIdeaTitle: 'Own project idea',
        dateTime: bookingTime,
        now: DateTime(2026, 8, 3, 8, 0),
      );
      expect(replacementError, isNull);
    });

    test('duplicate slots and weekly overload are rejected', () {
      controller.updateStaffLimits(
        supervisionCapacity: 1,
        currentSupervisees: 0,
      );
      final firstTime = DateTime(2026, 8, 4, 10, 0);
      expect(
        controller.bookMeeting(
          staffId: 'staff-1',
          studentName: 'First Student',
          studentEmail: 'first@example.com',
          projectIdeaTitle: 'Own project idea',
          dateTime: firstTime,
          now: DateTime(2026, 8, 3, 8, 0),
        ),
        isNull,
      );

      final error = controller.bookMeeting(
        staffId: 'staff-1',
        studentName: 'Second Student',
        studentEmail: 'second@example.com',
        projectIdeaTitle: 'Own project idea',
        dateTime: DateTime(2026, 8, 5, 11, 0),
        now: DateTime(2026, 8, 3, 8, 0),
      );
      expect(error, contains('weekly meeting capacity'));
    });

    test('supervision capacity prevents new bookings', () {
      controller.updateStaffLimits(
        supervisionCapacity: 2,
        currentSupervisees: 2,
      );

      final error = controller.bookMeeting(
        staffId: 'staff-1',
        studentName: 'Alex Student',
        studentEmail: 'alex@example.com',
        projectIdeaTitle: 'Own project idea',
        dateTime: DateTime(2026, 8, 4, 10, 0),
        now: DateTime(2026, 8, 3, 8, 0),
      );
      expect(error, contains('supervision capacity'));
    });

    test('changing supervision capacity also changes meeting capacity', () {
      controller.updateStaffLimits(
        supervisionCapacity: 8,
        currentSupervisees: 3,
      );

      expect(controller.currentStaff.supervisionCapacity, 8);
      expect(controller.currentStaff.weeklyMeetingLimit, 8);
      expect(controller.currentStaff.currentSupervisees, 3);
    });

    test('staff can add, update, and delete a project idea', () {
      final originalCount = controller.currentStaff.projectIdeas.length;

      controller.addProjectIdea(
        title: 'Testing Assistant',
        summary: 'Build a tool that proposes boundary-value test cases.',
        difficulty: 'Intermediate',
        technologies: ['Flutter', 'Dart'],
        isAvailable: true,
      );
      expect(
        controller.currentStaff.projectIdeas,
        hasLength(originalCount + 1),
      );

      final added = controller.currentStaff.projectIdeas.last;
      controller.updateProjectIdea(
        added.copyWith(isAvailable: false, difficulty: 'Advanced'),
      );
      expect(controller.currentStaff.projectIdeas.last.isAvailable, isFalse);
      expect(controller.currentStaff.projectIdeas.last.difficulty, 'Advanced');

      controller.deleteProjectIdea(added.id);
      expect(controller.currentStaff.projectIdeas, hasLength(originalCount));
    });
  });
}
