import 'package:flutter/material.dart';
import '../features/settings/settings_sheet.dart';
import '../features/logs/logs_sheet.dart';
import '../services/call_service.dart';
import '../services/sms_service.dart';
import '../services/log_service.dart';
import '../storage/prefs.dart';
import '../utils/constants.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _busy = false;

  Text _menuText(String s) => Text(
    s,
    textAlign: TextAlign.center,
    style: const TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.w900,
      fontSize: 36,
      letterSpacing: 1.5,
    ),
  );

  Future<void> _trigger() async {
    setState(() => _busy = true);
    final phone = await Prefs.getPhone();
    final direct = await Prefs.getDirect();
    final dual = await Prefs.getDual();
    final delay = await Prefs.getDelay();
    try {
      await CallService.call(phone, androidDirect: direct);
      await LogService.write('call', 'ok', info: phone);
      if (dual) {
        final sms = await Prefs.getSmsText();
        final pre = await Prefs.getSmsPrefix();
        final suf = await Prefs.getSmsSuffix();
        final silent = await Prefs.getSilentSms();
        await Future.delayed(Duration(milliseconds: delay));
        final cmd = (pre + sms + suf).trim();
        await SmsService.send(phone, cmd, androidSilent: silent);
        await LogService.write('sms', 'ok', info: cmd);
      }
    } catch (e) {
      await LogService.write('call/sms', 'error', info: e.toString());
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Ошибка: $e'), backgroundColor: Colors.redAccent));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _openSettings() async {
    final changed = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF111111),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (_) => const SettingsSheet(),
    );
    if (changed == true && mounted) setState(() {});
  }

  Future<void> _openLogs() async {
    await showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF111111),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (_) => const LogsSheet(),
    );
  }

  @override
  void initState() {
    super.initState();
    Prefs.ensureDefaults();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              const Spacer(flex: 2),
              GestureDetector(
                onTap: _busy ? null : _trigger,
                onLongPress: _openSettings,
                child: _menuText(_busy ? 'ЗВОНОК…' : 'ШЛАКБАУМ'),
              ),
              const Spacer(),
              GestureDetector(onTap: () {}, child: _menuText('ЧАТ')),
              const Spacer(),
              GestureDetector(onTap: () {}, child: _menuText('УБОРКА УЧАСТКА')),
              const Spacer(),
              GestureDetector(onTap: () {}, child: _menuText('КЛИНИНГ')),
              const Spacer(flex: 3),
            ],
          ),
          Positioned(
            left: 24,
            right: 24,
            bottom: 56,
            child: Container(
              height: 28,
              decoration: BoxDecoration(
                color: const Color(0xFFE53935),
                borderRadius: BorderRadius.circular(18),
              ),
            ),
          ),
          Positioned(
            right: 16,
            bottom: 12,
            child: GestureDetector(
              onLongPress: _openLogs,
              child: Text(
                kBrand,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.85),
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
