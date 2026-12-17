import 'dart:convert';
import 'dart:io';

import 'package:logger/src/data/dto/splunk_log_entry_dto.dart';
import 'package:logger/src/data/local/log_file_service.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class LogFileServiceImpl implements LogFileService {
  static const _maxFileSize = 40 * 1024;
  static const _filePrefix = 'das-log';
  static const _lastSavedFileName = '$_filePrefix-lastSavedFile.json';

  late final Future<Directory> _logDir = _createLogDir();
  late final Future<File> _currentCacheFile = _logDir.then((dir) => File(p.join(dir.path, _lastSavedFileName)));
  int? _currentFileSize;
  bool? _hasCompletedLogFiles;

  @override
  Future<bool> get hasCompletedLogFiles async => _hasCompletedLogFiles ?? (await completedLogFiles).isNotEmpty;

  @override
  Future<void> writeLog(SplunkLogEntryDto log) async {
    final file = await _currentCacheFile;
    final logBytes = utf8.encode(log.toJsonString());
    var currentSize = _currentFileSize ??= await file.exists() ? await file.length() : 0;

    if (currentSize > 0 && currentSize + logBytes.length + 1 >= _maxFileSize) {
      await completeCurrentFile();
      currentSize = 0;
    }

    final bytes = currentSize > 0 ? [...utf8.encode(','), ...logBytes] : logBytes;
    await file.writeAsBytes(bytes, mode: FileMode.append);
    _currentFileSize = currentSize + bytes.length;
  }

  @override
  Future<Iterable<File>> get completedLogFiles async {
    final logDir = await _logDir;
    final logFiles = await logDir.list().where(_isCompletedLogFile).cast<File>().toList();
    _hasCompletedLogFiles = logFiles.isNotEmpty;
    return logFiles;
  }

  @override
  Future<void> deleteLogFile(File file) async {
    await file.delete();
    _hasCompletedLogFiles = null;
  }

  @override
  Future<void> completeCurrentFile() async {
    final currentCacheFile = await _currentCacheFile;
    if (!await currentCacheFile.exists() || await currentCacheFile.length() == 0) return;

    await currentCacheFile.rename(await _logFilePathWithTimestamp());
    _currentFileSize = 0;
    _hasCompletedLogFiles = true;
  }

  Future<String> _logFilePathWithTimestamp() async {
    final logDir = await _logDir;
    return p.join(logDir.path, '$_filePrefix-${DateTime.now().millisecondsSinceEpoch}.json');
  }

  Future<Directory> _createLogDir() async {
    final appSupportDirectory = await getApplicationSupportDirectory();
    return Directory(p.join(appSupportDirectory.path, 'splunk-logs')).create(recursive: true);
  }

  bool _isCompletedLogFile(FileSystemEntity file) =>
      file is File && file.path.endsWith('.json') && !file.path.contains(_lastSavedFileName);
}
