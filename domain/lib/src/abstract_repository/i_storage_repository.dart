/// Contains abstract methods for implementing a storage.
abstract class IStorageRepository<T> {
  /// Saves a load of [T] in a storage.
  Future<void> save(T loadToSave);

  /// Reads a load of [T] from a storage.
  /// Returns [Null], if failed or unable to read.
  Future<T?> read();

  /// Removes data from a storage.
  Future<void> clearStorage();
}
