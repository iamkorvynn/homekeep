/// Document categories attached to an item or home system.
enum DocumentType {
  manual('manual', 'Manual'),
  receipt('receipt', 'Receipt'),
  warranty('warranty', 'Warranty'),
  invoice('invoice', 'Invoice'),
  certificate('certificate', 'Certificate'),
  photo('photo', 'Photo'),
  other('other', 'Other');

  const DocumentType(this.storageKey, this.label);

  final String storageKey;
  final String label;

  static DocumentType fromStorage(String? value) {
    for (final type in DocumentType.values) {
      if (type.storageKey == value) return type;
    }
    return DocumentType.other;
  }

  static bool isValidStorageKey(String? value) {
    if (value == null) return false;
    return DocumentType.values.any((t) => t.storageKey == value);
  }
}
