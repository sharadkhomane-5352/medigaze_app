import 'package:permission_handler/permission_handler.dart';

Future<bool> requestPermission() async {
  if (await Permission.photos.isGranted ||
      await Permission.storage.isGranted) {
    return true;
  }

  final status = await Permission.photos.request();

  if (status.isGranted) return true;

  if (status.isPermanentlyDenied) {
    openAppSettings();
  }

  return false;
}
