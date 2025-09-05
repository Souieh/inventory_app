import 'dart:convert';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'db_helper.dart';
import '../models/user.dart';

class DatabaseManager {
  static final DatabaseManager _instance = DatabaseManager._internal();
  factory DatabaseManager() => _instance;
  DatabaseManager._internal();

  static const String _databasesKey = 'inventory_databases';
  static const String _currentDatabaseKey = 'current_database';

  // Get all available databases
  Future<List<DatabaseInfo>> getAvailableDatabases() async {
    final prefs = await SharedPreferences.getInstance();
    final databasesJson = prefs.getStringList(_databasesKey) ?? [];
    
    return databasesJson.map((json) {
      final data = jsonDecode(json);
      return DatabaseInfo.fromMap(data);
    }).toList();
  }

  // Get current database
  Future<DatabaseInfo?> getCurrentDatabase() async {
    final prefs = await SharedPreferences.getInstance();
    final currentDbName = prefs.getString(_currentDatabaseKey);
    
    if (currentDbName == null) return null;
    
    final databases = await getAvailableDatabases();
    return databases.firstWhere(
      (db) => db.name == currentDbName,
      orElse: () => throw Exception('Current database not found'),
    );
  }

  // Set current database
  Future<void> setCurrentDatabase(String databaseName) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_currentDatabaseKey, databaseName);
  }

  // Create new database
  Future<DatabaseInfo> createDatabase({
    required String name,
    required String adminCode,
    required String adminPassword,
    required String adminName,
    bool includeDummyData = false,
  }) async {
    // Validate database name
    if (name.isEmpty || name.contains(' ')) {
      throw Exception('Database name cannot be empty or contain spaces');
    }

    // Check if database already exists
    final existingDatabases = await getAvailableDatabases();
    if (existingDatabases.any((db) => db.name == name)) {
      throw Exception('Database with this name already exists');
    }

    // Create database info
    final databaseInfo = DatabaseInfo(
      name: name,
      adminCode: adminCode,
      adminName: adminName,
      createdAt: DateTime.now(),
    );

    // Save database info
    await _saveDatabaseInfo(databaseInfo);

    // Initialize the database
    final dbHelper = DBHelper();
    await dbHelper.initializeDatabase(name);

    // Create admin user
    await dbHelper.insertUser(User(
      code: adminCode,
      name: adminName,
      password: adminPassword,
      role: 'admin',
      description: 'System Administrator',
    ));

    // Add dummy data if requested
    if (includeDummyData) {
      await dbHelper.generateDummyData();
    }

    return databaseInfo;
  }

  // Delete database
  Future<void> deleteDatabase(String databaseName) async {
    final prefs = await SharedPreferences.getInstance();
    
    // Get current databases
    final databases = await getAvailableDatabases();
    final updatedDatabases = databases.where((db) => db.name != databaseName).toList();
    
    // Save updated list
    final databasesJson = updatedDatabases.map((db) => jsonEncode(db.toMap())).toList();
    await prefs.setStringList(_databasesKey, databasesJson);

    // If this was the current database, clear it
    final currentDb = await getCurrentDatabase();
    if (currentDb?.name == databaseName) {
      await prefs.remove(_currentDatabaseKey);
    }

    // Delete the actual database file
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, '$databaseName.db');
    try {
      await deleteDatabase(path);
    } catch (e) {
      // Database file might not exist or already deleted
    }
  }

  // Save database info to preferences
  Future<void> _saveDatabaseInfo(DatabaseInfo databaseInfo) async {
    final prefs = await SharedPreferences.getInstance();
    final databases = await getAvailableDatabases();
    
    databases.add(databaseInfo);
    final databasesJson = databases.map((db) => jsonEncode(db.toMap())).toList();
    
    await prefs.setStringList(_databasesKey, databasesJson);
  }

  // Check if any databases exist
  Future<bool> hasAnyDatabases() async {
    final databases = await getAvailableDatabases();
    return databases.isNotEmpty;
  }
}

class DatabaseInfo {
  final String name;
  final String adminCode;
  final String adminName;
  final DateTime createdAt;

  DatabaseInfo({
    required this.name,
    required this.adminCode,
    required this.adminName,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'adminCode': adminCode,
      'adminName': adminName,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory DatabaseInfo.fromMap(Map<String, dynamic> map) {
    return DatabaseInfo(
      name: map['name'] ?? '',
      adminCode: map['adminCode'] ?? '',
      adminName: map['adminName'] ?? '',
      createdAt: DateTime.parse(map['createdAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  String get displayName => name;
  String get adminInfo => '$adminName ($adminCode)';
}