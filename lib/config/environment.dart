enum AppEnvironment { development, production }

const AppEnvironment currentEnvironment = AppEnvironment.development;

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
      AppEnvironment.production => const AppConfig(
        environment: AppEnvironment.production,
        enableLogs: false,
      ),
    };
  }
}
