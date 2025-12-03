import 'dart:io';
import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  Future<bool> requestPermissions() async {
    List<Permission> permissions = [Permission.microphone];
    if (Platform.isAndroid) permissions.add(Permission.bluetoothConnect);
    Map<Permission, PermissionStatus> statuses = await permissions.request();
    return statuses[Permission.microphone]?.isGranted ?? false;
  }
}