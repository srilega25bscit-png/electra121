import '../../core/config/app_config.dart';
import '../../core/network/api_client.dart';

/// Contract for backend operations, supporting local storage, REST API, or Firebase.
abstract class BackendService {
  Future<void> initialize();
  Future<bool> healthCheck();
}

/// Default local-first backend implementation.
class LocalBackendService implements BackendService {
  @override
  Future<void> initialize() async {
    // Local storage initialization hook (SharedPreferences / SQLite).
  }

  @override
  Future<bool> healthCheck() async => true;
}

/// REST API-backed implementation ready for remote sync.
class RemoteBackendService implements BackendService {
  final ApiClient _apiClient;

  RemoteBackendService({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  @override
  Future<void> initialize() async {
    // Remote session / token initialization hook.
  }

  @override
  Future<bool> healthCheck() async {
    try {
      await _apiClient.get('/health');
      return true;
    } catch (_) {
      return false;
    }
  }
}

/// Factory returning the active backend service based on [AppConfig].
BackendService createBackendService() {
  if (AppConfig.useRemoteBackend) {
    return RemoteBackendService();
  }
  return LocalBackendService();
}
