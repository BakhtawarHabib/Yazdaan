import 'dart:developer';
import 'package:permission_handler/permission_handler.dart';

class NotificationPermissions {
  static Future<void> request() async {
    final status = await Permission.notification.status;
    log("Notification Permission Status: $status");

    if (status.isDenied || status.isRestricted) {
      final newStatus = await Permission.notification.request();
      log("New Notification Permission Status: $newStatus");

      if (newStatus.isPermanentlyDenied) {
        log("Permissions permanently denied. Ask user to enable manually.");
      }
    }
  }
}
