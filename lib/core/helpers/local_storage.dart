import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

final localStorage = _LocalStorage.instance;

class _LocalStorage {
  _LocalStorage._();
  static final _LocalStorage _instance = _LocalStorage._();
  static _LocalStorage get instance => _instance;

  late SharedPreferences _sp;
  Future<void> init() async => _sp = await SharedPreferences.getInstance();

  final themeModeKey = "theme_mode_key";
  final localeKey = "locale_key";
  final userKey = "user_key";

  // Generic Getters and Setters
  Future<bool> save<T>(String key, T? value) async => switch (value) {
    String val => await _sp.setString(key, val),
    int val => await _sp.setInt(key, val),
    double val => await _sp.setDouble(key, val),
    bool val => await _sp.setBool(key, val),
    List<String> val => await _sp.setStringList(key, val),
    Map<String, dynamic> val => await _sp.setString(key, json.encode(val)),
    _ =>
      value == null
          ? await _sp.remove(key)
          : await _sp.setString(key, value.toString()),
  };

  T? find<T>(String key) => switch (T) {
    const (String) => _sp.getString(key) as T?,
    const (int) => _sp.getInt(key) as T?,
    const (double) => _sp.getDouble(key) as T?,
    const (bool) => _sp.getBool(key) as T?,
    const (List<String>) => _sp.getStringList(key) as T?,
    const (Map<String, dynamic>) => (() {
      final jsonString = _sp.getString(key);
      if (jsonString == null) return null;
      return json.decode(jsonString) as T;
    }()),
    _ => _sp.get(key) as T?,
  };

  Future<bool> remove<T>(T key) async => switch (key) {
    String val => await _sp.remove(val),
    List<String> val => await Future.wait(
      val.map((e) => _sp.remove(e)).toList(),
    ).then((_) => true),
    _ => false,
  };

  Future<bool> clear() async => await _sp.clear();

  bool exists(String key) => _sp.containsKey(key);
}
