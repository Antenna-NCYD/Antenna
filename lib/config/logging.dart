import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';

import '../data/rust/api/logging.dart';

const Map<String, Level> _libraryLevels = {
  'webrtc_ice': Level.SEVERE,
  'jni': Level.SEVERE,
};
const Level _defaultLibraryLevel = Level.WARNING;
const String _rustModuleSeparator = '::';
const int _maxMessageLength = 2000;
const int _levelWidth = 'ERROR'.length;

enum _LogSource {
  flutter('FLUTTER', loggerPrefix: 'antenna.'),
  rust('RUST', loggerPrefix: 'rust_lib_antenna::'),
  library('LIB');

  const _LogSource(this.label, {this.loggerPrefix});

  final String label;
  final String? loggerPrefix;

  static final int width = values
      .map((source) => source.label.length)
      .reduce(max);

  static _LogSource of(String loggerName) => values.firstWhere(
    (source) =>
        source.loggerPrefix != null &&
        loggerName.startsWith(source.loggerPrefix!),
    orElse: () => library,
  );
}

final Logger _errorLogger = Logger('antenna.errors');

void setupLogging() {
  final dartLevel = kDebugMode ? Level.FINE : Level.WARNING;
  final rustLevel = kDebugMode ? RustLogLevel.debug : RustLogLevel.warn;

  setRustLogLevel(level: rustLevel);
  Logger.root
    ..level = dartLevel
    ..onRecord.listen(_printLog);
  Logger('antenna.logging').fine(
    'Logs: dart=${dartLevel.name} rust=${rustLevel.name} libraries=$_libraryLevels',
  );

  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    _errorLogger.severe('Flutter error', details.exception, details.stack);
  };
  PlatformDispatcher.instance.onError = (error, stackTrace) {
    _errorLogger.severe('Uncaught error', error, stackTrace);
    return true;
  };
}

Future<Never> exitOnFatalError(
  String message,
  Object error,
  StackTrace stackTrace,
) async {
  _errorLogger.severe(message, error, stackTrace);
  await debugPrintDone;
  exit(1);
}

void _printLog(LogRecord record) {
  final source = _LogSource.of(record.loggerName);
  final name = _moduleName(record.loggerName, source);
  if (source == _LogSource.library &&
      record.level < (_libraryLevels[name] ?? _defaultLibraryLevel)) {
    return;
  }

  final level = _levelName(record.level).padRight(_levelWidth);
  final output = StringBuffer(
    '${_formatTime(record.time)} $level ${source.label.padRight(_LogSource.width)} $name: ${_truncate(record.message)}',
  );
  if (record.error != null) output.write('\nError: ${record.error}');
  if (record.stackTrace != null) output.write('\n${record.stackTrace}');
  debugPrint(output.toString());
}

String _moduleName(String loggerName, _LogSource source) {
  final prefix = source.loggerPrefix;
  if (prefix == null) return loggerName.split(_rustModuleSeparator).first;
  return loggerName.substring(prefix.length).split(_rustModuleSeparator).last;
}

String _levelName(Level level) => switch (level) {
  >= Level.SEVERE => 'ERROR',
  >= Level.WARNING => 'WARN',
  >= Level.INFO => 'INFO',
  >= Level.FINE => 'DEBUG',
  _ => 'TRACE',
};

String _formatTime(DateTime time) {
  String twoDigits(int value) => value.toString().padLeft(2, '0');
  final milliseconds = time.millisecond.toString().padLeft(3, '0');
  return '${twoDigits(time.hour)}:${twoDigits(time.minute)}:${twoDigits(time.second)}.$milliseconds';
}

String _truncate(String message) {
  if (message.length <= _maxMessageLength) return message;
  return '${message.substring(0, _maxMessageLength)}… (truncated, ${message.length} chars)';
}
