/// Selectable Phosphor icon keys for rooms and areas in the home.
enum RoomIconKey {
  house('house', 'House'),
  cookingPot('cooking_pot', 'Kitchen'),
  couch('couch', 'Living'),
  bed('bed', 'Bedroom'),
  bathtub('bathtub', 'Bathroom'),
  garage('garage', 'Garage'),
  tree('tree', 'Yard / Exterior'),
  desktop('desktop', 'Office'),
  washingMachine('washing_machine', 'Laundry'),
  stairs('stairs', 'Hall / Stairs'),
  warehouse('warehouse', 'Basement / Attic'),
  door('door', 'Entryway'),
  lamp('lamp', 'Dining / Lounge'),
  toolbox('toolbox', 'Utility / Shop'),
  tag('tag', 'Area');

  const RoomIconKey(this.storageKey, this.label);

  final String storageKey;
  final String label;

  static RoomIconKey fromStorage(String? value) {
    for (final key in RoomIconKey.values) {
      if (key.storageKey == value) return key;
    }
    return RoomIconKey.house;
  }

  static bool isValidStorageKey(String? value) {
    if (value == null) return false;
    return RoomIconKey.values.any((k) => k.storageKey == value);
  }
}
