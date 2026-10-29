import 'package:flutter/foundation.dart';

enum AppEnvironment { development, release }

const AppEnvironment currentEnvironment = kReleaseMode
    ? AppEnvironment.release
    : AppEnvironment.development;

final class AppConfig {
  const AppConfig({required this.environment, required this.enableLogs});

  final AppEnvironment environment;
  final bool enableLogs;

  static AppConfig current() {
    return switch (currentEnvironment) {
      AppEnvironment.development => const AppConfig(
        environment: AppEnvironment.development,
        enableLogs: true,
      ),
      AppEnvironment.release => const AppConfig(
        environment: AppEnvironment.release,
        enableLogs: false,
      ),
    };
  }
}
