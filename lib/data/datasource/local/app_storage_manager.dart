/// Abstract interface for storage operations
/// Defines basic storage methods for saving, retrieving, removing, and clearing data
abstract class StorageInterface {
  Future<void> save<T>(String key, T value);

  Future<T?> get<T>(String key);

  Future<void> remove(String key);

  Future<void> clear();
}

/// Abstract base class for storage management
/// Provides common storage operations with type safety
abstract class AppStorageManager<T> {
  /// The underlying storage implementation (secure storage, shared preferences, etc.)
  StorageInterface get storage;

  /// Unique key for storing/retrieving the value
  String get key;

  /// Save a value to storage
  Future<void> saveValue(T value) async {
    await storage.save<T>(key, value);
  }

  /// Retrieve a value from storage
  Future<T?> getValue() async {
    final storedValue = await storage.get<T?>(key);

    return storedValue;
  }

  /// Delete the stored value
  /// Returns true if successful, false otherwise
  Future<bool> delete() async {
    try {
      await storage.remove(key);
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Clear all data from storage
  Future<void> clearAll() async {
    try {
      await storage.clear();
    } catch (e) {
      rethrow;
    }
  }
}

/// Abstract class for storage managers that need JSON serialization
/// Extends AppStorageManager to provide JSON mapping capabilities
abstract class JsonMappableStorageManager<T> extends AppStorageManager<T> {
  /// Convert a value to JSON format for storage
  Map<String, dynamic> toJson(T value);

  /// Convert JSON data back to the original type
  T fromJson(Map<String, dynamic> json);

  @override
  Future<void> saveValue(T value) async {
    final jsonData = toJson(value);

    await storage.save<Map<String, dynamic>>(key, jsonData);
  }

  @override
  Future<T?> getValue() async {
    final jsonData = await storage.get<Map<String, dynamic>>(key);

    if (jsonData == null) return null;

    return fromJson(jsonData);
  }
}
