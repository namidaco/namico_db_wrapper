part of '../../namico_db_wrapper.dart';

class DatabaseDisposedEarlyException implements Exception {
  final DbWrapperFileInfo fileInfo;
  final DBConfig config;
  final SqliteException? openError;

  const DatabaseDisposedEarlyException({
    required this.fileInfo,
    required this.config,
    this.openError,
  });

  @override
  String toString() {
    final openError = this.openError;
    final reason = openError == null ? 'DB was closed before receiving result.' : 'DB failed to open: $openError';
    return '$reason\n${fileInfo.file}\n$config';
  }
}
