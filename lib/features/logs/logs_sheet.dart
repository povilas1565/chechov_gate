import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../../services/log_service.dart';

class LogsSheet extends StatefulWidget {
  const LogsSheet({super.key});

  @override
  State<LogsSheet> createState() => _LogsSheetState();
}

class _LogsSheetState extends State<LogsSheet> {
  String content = 'Загрузка…';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    content = await LogService.readAll();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Журнал', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          SizedBox(
            height: 220,
            child: SingleChildScrollView(child: SelectableText(content, style: const TextStyle(fontSize: 12))),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              ElevatedButton(
                onPressed: () async {
                  final f = await LogService.exportFile();
                  await Share.shareXFiles([XFile(f.path)], text: 'Логи Chehoff Gate');
                },
                child: const Text('Экспорт CSV'),
              ),
              const SizedBox(width: 8),
              OutlinedButton(
                onPressed: () async {
                  await LogService.clear();
                  if (context.mounted) Navigator.pop(context);
                },
                child: const Text('Очистить'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
