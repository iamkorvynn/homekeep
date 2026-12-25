/// Metadata for a versioned on-device backup snapshot.
class BackupSnapshotRecord {
  const BackupSnapshotRecord({
    required this.id,
    required this.label,
    required this.schemaVersion,
    required this.recordCount,
    required this.payloadBytes,
    required this.createdAt,
  });

  final int id;
  final String label;
  final int schemaVersion;
  final int recordCount;
  final int payloadBytes;
  final DateTime createdAt;
}
