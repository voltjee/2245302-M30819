import 'package:flutter/material.dart';
import 'package:up2245302/app.dart';
import 'package:up2245302/controllers/app_controller.dart';
import 'package:up2245302/repositories/in_memory_staff_repository.dart';

// App entry point.
void main() {
  final controller = AppController(InMemoryStaffRepository());
  runApp(SupervisorFinderApp(controller: controller));
}
