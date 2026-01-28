import 'package:shared_preferences/shared_preferences.dart';
import '../error/exceptions.dart';
import '../utils/logger.dart';

/// Abstract local storage interface
abstract class LocalStorageService {
  Future<void> saveString(String key, String value);
  Future<String?> getString(String key);
  Future<void> saveInt(String key, int value);
  Future<int?> getInt(String key);
  Future<void> saveBool(String key, bool value);
  Future<bool?> getBool(String key);
  Future<void> saveList(String key, List<String> value);
  Future<List<String>?> getList(String key);
  Future<void> remove(String key);
  Future<void> clear();
}

/// Implementation of LocalStorageService using SharedPreferences
class LocalStorageServiceImpl implements LocalStorageService {
  final SharedPreferences _prefs;

  LocalStorageServiceImpl(this._prefs);

  @override
  Future<void> saveString(String key, String value) async {
    try {
      await _prefs.setString(key, value);
      AppLogger.debug('Saved string: $key');
    } catch (e) {
      AppLogger.error('Error saving string: $key', e);
      throw LocalStorageException('Failed to save string: $key');
    }
  }

  @override
  Future<String?> getString(String key) async {
    try {
      return _prefs.getString(key);
    } catch (e) {
      AppLogger.error('Error getting string: $key', e);
      throw LocalStorageException('Failed to get string: $key');
    }
  }

  @override
  Future<void> saveInt(String key, int value) async {
    try {
      await _prefs.setInt(key, value);
      AppLogger.debug('Saved int: $key');
    } catch (e) {
      AppLogger.error('Error saving int: $key', e);
      throw LocalStorageException('Failed to save int: $key');
    }
  }

  @override
  Future<int?> getInt(String key) async {
    try {
      return _prefs.getInt(key);
    } catch (e) {
      AppLogger.error('Error getting int: $key', e);
      throw LocalStorageException('Failed to get int: $key');
    }
  }

  @override
  Future<void> saveBool(String key, bool value) async {
    try {
      await _prefs.setBool(key, value);
      AppLogger.debug('Saved bool: $key');
    } catch (e) {
      AppLogger.error('Error saving bool: $key', e);
      throw LocalStorageException('Failed to save bool: $key');
    }
  }

  @override
  Future<bool?> getBool(String key) async {
    try {
      return _prefs.getBool(key);
    } catch (e) {
      AppLogger.error('Error getting bool: $key', e);
      throw LocalStorageException('Failed to get bool: $key');
    }
  }

  @override
  Future<void> saveList(String key, List<String> value) async {
    try {
      await _prefs.setStringList(key, value);
      AppLogger.debug('Saved list: $key');
    } catch (e) {
      AppLogger.error('Error saving list: $key', e);
      throw LocalStorageException('Failed to save list: $key');
    }
  }

  @override
  Future<List<String>?> getList(String key) async {
    try {
      return _prefs.getStringList(key);
    } catch (e) {
      AppLogger.error('Error getting list: $key', e);
      throw LocalStorageException('Failed to get list: $key');
    }
  }

  @override
  Future<void> remove(String key) async {
    try {
      await _prefs.remove(key);
      AppLogger.debug('Removed key: $key');
    } catch (e) {
      AppLogger.error('Error removing key: $key', e);
      throw LocalStorageException('Failed to remove key: $key');
    }
  }

  @override
  Future<void> clear() async {
    try {
      await _prefs.clear();
      AppLogger.debug('Cleared all preferences');
    } catch (e) {
      AppLogger.error('Error clearing preferences', e);
      throw LocalStorageException('Failed to clear preferences');
    }
  }
}
