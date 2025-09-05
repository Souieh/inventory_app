import 'package:flutter/foundation.dart';
import 'package:inventory_app/models/article.dart';
import 'package:inventory_app/models/location.dart';
import 'package:inventory_app/models/user.dart';
import 'package:inventory_app/services/db_helper.dart';
import 'package:inventory_app/services/session_manager.dart';

class DataProvider with ChangeNotifier {
  final DBHelper _dbHelper = DBHelper();
  final SessionManager _sessionManager;

  // Cache for frequently accessed data
  Map<String, dynamic> _cache = {};
  DateTime? _lastCacheUpdate;
  static const Duration _cacheExpiry = Duration(minutes: 5);

  DataProvider(this._sessionManager);

  // Cache management
  bool get _isCacheValid {
    if (_lastCacheUpdate == null) return false;
    return DateTime.now().difference(_lastCacheUpdate!) < _cacheExpiry;
  }

  void _updateCache(String key, dynamic value) {
    _cache[key] = value;
    _lastCacheUpdate = DateTime.now();
  }

  T? _getFromCache<T>(String key) {
    if (!_isCacheValid) {
      _cache.clear();
      return null;
    }
    return _cache[key] as T?;
  }

  void clearCache() {
    _cache.clear();
    _lastCacheUpdate = null;
    notifyListeners();
  }

  // Optimized data loading methods
  Future<List<Article>> getArticles({
    String? category,
    String? location,
    int? limit,
    int? offset,
    bool useCache = true,
  }) async {
    final cacheKey = 'articles_${_sessionManager.user?.code}_${category}_${location}_${limit}_${offset}';
    
    if (useCache) {
      final cached = _getFromCache<List<Article>>(cacheKey);
      if (cached != null) return cached;
    }

    final articles = await _dbHelper.getArticles(
      agentCode: _sessionManager.user?.role == 'agent' ? _sessionManager.user?.code : null,
      category: category,
      location: location,
      limit: limit,
      offset: offset,
    );

    if (useCache) {
      _updateCache(cacheKey, articles);
    }

    return articles;
  }

  Future<List<Location>> getLocations({
    int? limit,
    int? offset,
    bool useCache = true,
  }) async {
    final cacheKey = 'locations_${_sessionManager.user?.code}_${limit}_${offset}';
    
    if (useCache) {
      final cached = _getFromCache<List<Location>>(cacheKey);
      if (cached != null) return cached;
    }

    final locations = await _dbHelper.getLocations(
      agentCode: _sessionManager.user?.role == 'agent' ? _sessionManager.user?.code : null,
    );

    if (useCache) {
      _updateCache(cacheKey, locations);
    }

    return locations;
  }

  Future<Map<String, int>> getDashboardCounts({bool useCache = true}) async {
    final cacheKey = 'dashboard_counts_${_sessionManager.user?.code}';
    
    if (useCache) {
      final cached = _getFromCache<Map<String, int>>(cacheKey);
      if (cached != null) return cached;
    }

    final counts = <String, int>{};
    
    // Load counts in parallel for better performance
    final futures = await Future.wait([
      _dbHelper.getArticlesCount(
        agentCode: _sessionManager.user?.role == 'agent' ? _sessionManager.user?.code : null,
      ),
      _dbHelper.getLocationsCount(
        agentCode: _sessionManager.user?.role == 'agent' ? _sessionManager.user?.code : null,
      ),
      _dbHelper.getUsersCount(role: 'agent'),
    ]);

    counts['articles'] = futures[0];
    counts['locations'] = futures[1];
    counts['agents'] = futures[2];

    if (useCache) {
      _updateCache(cacheKey, counts);
    }

    return counts;
  }

  Future<Map<String, double>> getConditionCounts({bool useCache = true}) async {
    final cacheKey = 'condition_counts_${_sessionManager.user?.code}';
    
    if (useCache) {
      final cached = _getFromCache<Map<String, double>>(cacheKey);
      if (cached != null) return cached;
    }

    try {
      final db = await _dbHelper.database;
      final agentCode = _sessionManager.user?.role == 'agent' ? _sessionManager.user?.code : null;
      
      String whereClause = '';
      List<dynamic> whereArgs = [];
      if (agentCode != null) {
        whereClause = 'WHERE agentCode = ?';
        whereArgs.add(agentCode);
      }
      
      final result = await db.rawQuery('''
        SELECT condition, COUNT(*) as count 
        FROM articles 
        $whereClause
        GROUP BY condition
      ''', whereArgs);
      
      final counts = <String, double>{
        'New': 0,
        'Good': 0,
        'Working': 0,
        'Needs Repair': 0,
        'Broken': 0,
        'Unknown': 0,
      };

      for (final row in result) {
        final condition = row['condition'] as String?;
        final count = row['count'] as int;
        if (condition != null && counts.containsKey(condition)) {
          counts[condition] = count.toDouble();
        } else {
          counts['Unknown'] = counts['Unknown']! + count;
        }
      }

      if (useCache) {
        _updateCache(cacheKey, counts);
      }

      return counts;
    } catch (e) {
      return {
        'New': 0,
        'Good': 0,
        'Working': 0,
        'Needs Repair': 0,
        'Broken': 0,
        'Unknown': 0,
      };
    }
  }

  // Invalidate cache when data changes
  Future<void> insertArticle(Article article) async {
    await _dbHelper.insertArticle(article);
    clearCache();
  }

  Future<void> insertLocation(Location location) async {
    await _dbHelper.insertLocation(location);
    clearCache();
  }

  Future<void> insertUser(User user) async {
    await _dbHelper.insertUser(user);
    clearCache();
  }

  Future<void> updateArticle(Article article) async {
    await _dbHelper.updateArticle(article);
    clearCache();
  }

  Future<void> updateLocation(Location location) async {
    await _dbHelper.updateLocation(location);
    clearCache();
  }

  Future<void> deleteArticle(String code) async {
    await _dbHelper.deleteArticle(code);
    clearCache();
  }

  Future<void> deleteLocation(String code) async {
    await _dbHelper.deleteLocation(code);
    clearCache();
  }
}