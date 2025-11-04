import 'dart:io';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';

class LogService {
  static Future<File> _file() async {
    final dir = await getApplicationDocumentsDirectory();
    final f = File('${dir.path}/chechov_gate_log.csv');
    if (!await f.exists()) {
      await f.writeAsString('datetime,action,result,info\n');
    }
    return f;
  }

  static Future<void> write(String action, String result, {String info = ''}) async {
    final f = await _file();
    final ts = DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());
    final safe = info.replaceAll('"', '\"');
    await f.writeAsString('"$ts","$action","$result","$safe"\n', mode: FileMode.append);
  }

  static Future<String> readAll() async {
    final f = await _file();
    return await f.readAsString();
  }

  static Future<void> clear() async {
    final f = await _file();
    await f.writeAsString('datetime,action,result,info\n');
  }

  static Future<File> exportFile() async => _file();
}
