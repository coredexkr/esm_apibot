import 'package:logger/logger.dart';

class AppLogger {
  // -----------------------------
  // Singleton Instance
  // -----------------------------
  AppLogger._internal() {
    _logger = Logger(
      level: Level.info,
      printer: PrettyPrinter(
        methodCount: 0,
        errorMethodCount: 5,
        lineLength: 80,
        dateTimeFormat: DateTimeFormat.dateAndTime,
        colors: true,
      ),
    );
  }

  static final AppLogger instance = AppLogger._internal();

  // -----------------------------
  // Logger 인스턴스
  // -----------------------------
  late Logger _logger;

  // -----------------------------
  // Level 동적 변경
  // -----------------------------
  void setLevel(Level level) {
    _logger = Logger(
      level: level,
      printer: PrettyPrinter(
        methodCount: 0,
        errorMethodCount: 5,
        lineLength: 80,
        dateTimeFormat: DateTimeFormat.dateAndTime,
        colors: true,
      ),
    );
  }

  // 기본 로그 함수들
  void trace(String message) => _logger.t(message);
  void debug(String message) => _logger.d(message);
  void info(String message)  => _logger.i(message);
  void warn(String message)  => _logger.w(message);
  void error(String message, {Object? err, StackTrace? st}) => _logger.e(message, error: err, stackTrace: st);

  // JSON 출력용
  void json(Map<String, dynamic> data) => _logger.i(data);
}
