import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/scan_history.dart';
import '../models/user_profile.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<void> saveScanHistory(ScanHistory scan) async {
    final List<String> history = _prefs?.getStringList('scan_history') ?? [];
    history.insert(0, jsonEncode(scan.toJson()));
    if (history.length > 100) {
      history.removeRange(100, history.length);
    }
    await _prefs?.setStringList('scan_history', history);
  }

  List<ScanHistory> getScanHistory() {
    final List<String> history = _prefs?.getStringList('scan_history') ?? [];
    return history.map((json) => ScanHistory.fromJson(jsonDecode(json))).toList();
  }

  Future<void> clearScanHistory() async {
    await _prefs?.remove('scan_history');
  }

  Future<void> saveUserProfile(UserProfile profile) async {
    await _prefs?.setString('user_profile', jsonEncode(profile.toJson()));
  }

  UserProfile? getUserProfile() {
    final String? profileJson = _prefs?.getString('user_profile');
    if (profileJson == null) return null;
    return UserProfile.fromJson(jsonDecode(profileJson));
  }

  Future<void> saveSetting(String key, dynamic value) async {
    if (value is String) {
      await _prefs?.setString(key, value);
    } else if (value is int) {
      await _prefs?.setInt(key, value);
    } else if (value is bool) {
      await _prefs?.setBool(key, value);
    } else if (value is double) {
      await _prefs?.setDouble(key, value);
    }
  }

  T? getSetting<T>(String key, {T? defaultValue}) {
    if (T == String) {
      return (_prefs?.getString(key) ?? defaultValue) as T?;
    } else if (T == int) {
      return (_prefs?.getInt(key) ?? defaultValue) as T?;
    } else if (T == bool) {
      return (_prefs?.getBool(key) ?? defaultValue) as T?;
    } else if (T == double) {
      return (_prefs?.getDouble(key) ?? defaultValue) as T?;
    }
    return defaultValue;
  }
}
