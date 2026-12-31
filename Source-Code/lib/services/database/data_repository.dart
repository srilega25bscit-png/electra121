import 'package:sqflite/sqflite.dart';

import '../backend/backend_service.dart';
import 'database_service.dart';

/// Unified repository connecting [BackendService] and [DatabaseService]
/// to manage users, profiles, bookmarks, content, and app settings.
class DataRepository {
  final DatabaseService _dbService;
  final BackendService _backendService;

  DataRepository({
    DatabaseService? dbService,
    BackendService? backendService,
  })  : _dbService = dbService ?? DatabaseService.instance,
        _backendService = backendService ?? createBackendService();

  Future<void> initialize() async {
    await _backendService.initialize();
    await _dbService.database;
  }

  Future<void> upsertUser({
    required String name,
    required String email,
    required bool isVerified,
  }) async {
    final db = await _dbService.database;
    await db.insert(
      'users',
      {
        'name': name,
        'email': email,
        'is_verified': isVerified ? 1 : 0,
        'created_at': DateTime.now().toIso8601String(),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> saveSetting(String key, String value) async {
    final db = await _dbService.database;
    await db.insert(
      'app_settings',
      {'key': key, 'value': value},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<String?> getSetting(String key) async {
    final db = await _dbService.database;
    final rows = await db.query('app_settings', where: 'key = ?', whereArgs: [key]);
    if (rows.isEmpty) return null;
    return rows.first['value'] as String?;
  }
}
