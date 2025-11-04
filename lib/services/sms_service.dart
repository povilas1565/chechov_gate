import 'dart:io';
import 'package:permission_handler/permission_handler.dart';
import 'package:telephony/telephony.dart';
import 'package:url_launcher/url_launcher.dart';

class SmsService {
  static Future<void> send(String phone, String body, {bool androidSilent = false}) async {
    final normalized = phone.replaceAll(' ', '');
    if (Platform.isAndroid && androidSilent) {
      final p = await Permission.sms.request();
      if (!p.isGranted) throw Exception('Нет разрешения SEND_SMS');
      final telephony = Telephony.instance;
      await telephony.sendSms(to: normalized, message: body);
      return;
    }
    final uri = Uri(scheme: 'sms', path: normalized, queryParameters: {'body': body});
    if (!await canLaunchUrl(uri)) throw Exception('Невозможно открыть SMS');
    await launchUrl(uri, mode: LaunchMode.platformDefault);
  }
}
