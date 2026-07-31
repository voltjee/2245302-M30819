import 'package:up2245302/models/staff_profile.dart';

// Staff storage interface.
abstract interface class StaffRepository {
  List<StaffProfile> getAll();
  void saveAll(List<StaffProfile> profiles);
}
