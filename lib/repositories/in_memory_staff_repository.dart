import 'package:up2245302/data/seed_data.dart';
import 'package:up2245302/models/staff_profile.dart';
import 'package:up2245302/repositories/staff_repository.dart';

// In-memory storage.
class InMemoryStaffRepository implements StaffRepository {
  InMemoryStaffRepository({List<StaffProfile>? initialProfiles})
      : _profiles = List<StaffProfile>.from(initialProfiles ?? SeedData.profiles);

  List<StaffProfile> _profiles;

  @override
  List<StaffProfile> getAll() => List<StaffProfile>.unmodifiable(_profiles);

  @override
  void saveAll(List<StaffProfile> profiles) {
    _profiles = List<StaffProfile>.from(profiles);
  }
}
