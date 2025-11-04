import 'dart:io';
import 'package:flutter/material.dart';
import '../../storage/prefs.dart';
import '../../utils/validators.dart';

class SettingsSheet extends StatefulWidget {
  const SettingsSheet({super.key});

  @override
  State<SettingsSheet> createState() => _SettingsSheetState();
}

class _SettingsSheetState extends State<SettingsSheet> {
  final _phone = TextEditingController();
  final _sms = TextEditingController(text: 'open');
  final _pre = TextEditingController();
  final _suf = TextEditingController();
  final _delay = TextEditingController(text: '700');

  bool _direct = true;
  bool _dual = false;
  bool _silent = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    _phone.text = await Prefs.getPhone();
    _direct = await Prefs.getDirect();
    _dual = await Prefs.getDual();
    _delay.text = (await Prefs.getDelay()).toString();
    _sms.text = await Prefs.getSmsText();
    _pre.text = await Prefs.getSmsPrefix();
    _suf.text = await Prefs.getSmsSuffix();
    _silent = await Prefs.getSilentSms();
    setState(() {});
  }

  @override
  void dispose() {
    _phone.dispose();
    _sms.dispose();
    _pre.dispose();
    _suf.dispose();
    _delay.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
        left: 16, right: 16, top: 16,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Настройки', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            TextField(
              controller: _phone,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'Номер GSM', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 8),
            if (Platform.isAndroid) SwitchListTile(
              title: const Text('Android: прямой вызов'),
              value: _direct,
              onChanged: (v) => setState(() => _direct = v),
            ),
            const Divider(),
            SwitchListTile(
              title: const Text('Двойной режим: звонок → SMS'),
              value: _dual,
              onChanged: (v) => setState(() => _dual = v),
            ),
            if (_dual) ...[
              TextField(controller: _sms, decoration: const InputDecoration(labelText: 'Текст SMS', border: OutlineInputBorder())),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(child: TextField(controller: _pre, decoration: const InputDecoration(labelText: 'Префикс', border: OutlineInputBorder()))),
                  const SizedBox(width: 8),
                  Expanded(child: TextField(controller: _suf, decoration: const InputDecoration(labelText: 'Суффикс', border: OutlineInputBorder()))),
                ],
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _delay,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Задержка перед SMS (мс)', border: OutlineInputBorder()),
              ),
              if (Platform.isAndroid) SwitchListTile(
                title: const Text('Android: тихая SMS'),
                value: _silent,
                onChanged: (v) => setState(() => _silent = v),
              ),
            ],
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () async {
                final phone = _phone.text.trim();
                if (!isPhoneValid(phone)) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Введите корректный номер')));
                  return;
                }
                await Prefs.setPhone(phone);
                await Prefs.setDirect(_direct);
                await Prefs.setDual(_dual);
                await Prefs.setDelay(int.tryParse(_delay.text.trim()) ?? 700);
                await Prefs.setSmsText(_sms.text.trim().isEmpty ? 'open' : _sms.text.trim());
                await Prefs.setSmsPrefix(_pre.text.trim());
                await Prefs.setSmsSuffix(_suf.text.trim());
                await Prefs.setSilentSms(_silent);
                if (context.mounted) Navigator.pop(context, true);
              },
              child: const Text('Сохранить'),
            ),
          ],
        ),
      ),
    );
  }
}
