// Meeting status values.
enum BookingStatus { pending, confirmed, rejected, completed }

extension BookingStatusDetails on BookingStatus {
  String get label {
    switch (this) {
      case BookingStatus.pending:
        return 'Pending';
      case BookingStatus.confirmed:
        return 'Confirmed';
      case BookingStatus.rejected:
        return 'Rejected';
      case BookingStatus.completed:
        return 'Completed';
    }
  }

  String get description {
    switch (this) {
      case BookingStatus.pending:
        return 'The staff member has not decided yet.';
      case BookingStatus.confirmed:
        return 'The meeting request has been accepted.';
      case BookingStatus.rejected:
        return 'The meeting request has been declined.';
      case BookingStatus.completed:
        return 'The meeting has already taken place.';
    }
  }
}

class MeetingBooking {
  const MeetingBooking({
    required this.id,
    required this.staffId,
    required this.staffName,
    required this.studentName,
    required this.studentEmail,
    required this.projectIdeaTitle,
    required this.dateTime,
    this.status = BookingStatus.pending,
  });

  final String id;
  final String staffId;
  final String staffName;
  final String studentName;
  final String studentEmail;
  final String projectIdeaTitle;
  final DateTime dateTime;
  final BookingStatus status;

  // Pending and confirmed keep the slot.
  bool get blocksTimeSlot =>
      status == BookingStatus.pending || status == BookingStatus.confirmed;

  // Rejected meetings do not count.
  bool get countsTowardsWeeklyLimit => status != BookingStatus.rejected;

  bool get isPending => status == BookingStatus.pending;
  bool get isConfirmed => status == BookingStatus.confirmed;
  bool get isRejected => status == BookingStatus.rejected;
  bool get isCompleted => status == BookingStatus.completed;

  MeetingBooking copyWith({
    String? id,
    String? staffId,
    String? staffName,
    String? studentName,
    String? studentEmail,
    String? projectIdeaTitle,
    DateTime? dateTime,
    BookingStatus? status,
  }) {
    return MeetingBooking(
      id: id ?? this.id,
      staffId: staffId ?? this.staffId,
      staffName: staffName ?? this.staffName,
      studentName: studentName ?? this.studentName,
      studentEmail: studentEmail ?? this.studentEmail,
      projectIdeaTitle: projectIdeaTitle ?? this.projectIdeaTitle,
      dateTime: dateTime ?? this.dateTime,
      status: status ?? this.status,
    );
  }
}
