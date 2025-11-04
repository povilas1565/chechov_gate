import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';

class CallService {
  static Future<void> call(String phone, {bool androidDirect = true}) async {
    final normalized = phone.replaceAll(' ', '');
    if (Platform.isAndroid && androidDirect) {
      final perm = await Permission.phone.request();
      if (!perm.isGranted) throw Exception('Нет разрешения CALL_PHONE');
      final ok = await FlutterPhoneDirectCaller.callNumber(normalized);
      if (ok != true) throw Exception('Не удалось совершить прямой вызов');
      HapticFeedback.selectionClick();
      return;
    }
    final uri = Uri(scheme: 'tel', path: normalized);
    if (!await canLaunchUrl(uri)) throw Exception('Невозможно открыть звонилку');
    await launchUrl(uri, mode: LaunchMode.platformDefault);
  }
}
