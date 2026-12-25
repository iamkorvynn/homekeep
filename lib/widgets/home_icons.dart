import 'package:material_ui/material_ui.dart';

import '../domain/models/document_type.dart';
import '../domain/models/item_category.dart';
import '../domain/models/room_icon.dart';
import '../domain/models/service_type.dart';
import '../theme/homekeep_colors.dart';
import 'phosphor_shim.dart';

/// Maps HomeKeep domain enums to Phosphor icons and locked palette accents.
abstract final class HomeIcons {
  static PhosphorIconData forCategory(ItemCategory category) {
    switch (category) {
      case ItemCategory.appliance:
        return PhosphorIconsDuotone.washingMachine;
      case ItemCategory.hvac:
        return PhosphorIconsDuotone.fan;
      case ItemCategory.plumbing:
        return PhosphorIconsDuotone.drop;
      case ItemCategory.electrical:
        return PhosphorIconsDuotone.lightning;
      case ItemCategory.structure:
        return PhosphorIconsDuotone.wall;
      case ItemCategory.security:
        return PhosphorIconsDuotone.shieldCheck;
      case ItemCategory.other:
        return PhosphorIconsDuotone.toolbox;
    }
  }

  static PhosphorIconData forCategoryRegular(ItemCategory category) {
    switch (category) {
      case ItemCategory.appliance:
        return PhosphorIconsRegular.washingMachine;
      case ItemCategory.hvac:
        return PhosphorIconsRegular.fan;
      case ItemCategory.plumbing:
        return PhosphorIconsRegular.drop;
      case ItemCategory.electrical:
        return PhosphorIconsRegular.lightning;
      case ItemCategory.structure:
        return PhosphorIconsRegular.wall;
      case ItemCategory.security:
        return PhosphorIconsRegular.shieldCheck;
      case ItemCategory.other:
        return PhosphorIconsRegular.toolbox;
    }
  }

  /// Palette fill color for category glyphs, discs, and chart bars.
  static Color colorForCategory(ItemCategory category) {
    switch (category) {
      case ItemCategory.appliance:
        return HomeColors.slate;
      case ItemCategory.hvac:
        return HomeColors.brass;
      case ItemCategory.plumbing:
        return const Color(0xFF3E6670);
      case ItemCategory.electrical:
        return HomeColors.brassDeep;
      case ItemCategory.structure:
        return HomeColors.moss;
      case ItemCategory.security:
        return HomeColors.mossDeep;
      case ItemCategory.other:
        return HomeColors.inkMuted;
    }
  }

  static PhosphorIconData forRoom(RoomIconKey key) {
    switch (key) {
      case RoomIconKey.house:
        return PhosphorIconsDuotone.house;
      case RoomIconKey.cookingPot:
        return PhosphorIconsDuotone.cookingPot;
      case RoomIconKey.couch:
        return PhosphorIconsDuotone.couch;
      case RoomIconKey.bed:
        return PhosphorIconsDuotone.bed;
      case RoomIconKey.bathtub:
        return PhosphorIconsDuotone.bathtub;
      case RoomIconKey.garage:
        return PhosphorIconsDuotone.garage;
      case RoomIconKey.tree:
        return PhosphorIconsDuotone.tree;
      case RoomIconKey.desktop:
        return PhosphorIconsDuotone.desktop;
      case RoomIconKey.washingMachine:
        return PhosphorIconsDuotone.washingMachine;
      case RoomIconKey.stairs:
        return PhosphorIconsDuotone.stairs;
      case RoomIconKey.warehouse:
        return PhosphorIconsDuotone.warehouse;
      case RoomIconKey.door:
        return PhosphorIconsDuotone.door;
      case RoomIconKey.lamp:
        return PhosphorIconsDuotone.lamp;
      case RoomIconKey.toolbox:
        return PhosphorIconsDuotone.toolbox;
      case RoomIconKey.tag:
        return PhosphorIconsDuotone.tag;
    }
  }

  static PhosphorIconData forServiceType(ServiceType type) {
    switch (type) {
      case ServiceType.maintenance:
        return PhosphorIconsRegular.wrench;
      case ServiceType.repair:
        return PhosphorIconsRegular.hammer;
      case ServiceType.inspection:
        return PhosphorIconsRegular.clipboardText;
      case ServiceType.installation:
        return PhosphorIconsRegular.plug;
      case ServiceType.other:
        return PhosphorIconsRegular.notePencil;
    }
  }

  static Color colorForServiceType(ServiceType type) {
    switch (type) {
      case ServiceType.maintenance:
        return HomeColors.moss;
      case ServiceType.repair:
        return HomeColors.rust;
      case ServiceType.inspection:
        return HomeColors.brass;
      case ServiceType.installation:
        return HomeColors.slate;
      case ServiceType.other:
        return HomeColors.inkMuted;
    }
  }

  static PhosphorIconData forDocumentType(DocumentType type) {
    switch (type) {
      case DocumentType.manual:
        return PhosphorIconsRegular.fileText;
      case DocumentType.receipt:
        return PhosphorIconsRegular.receipt;
      case DocumentType.warranty:
        return PhosphorIconsRegular.shieldCheck;
      case DocumentType.invoice:
        return PhosphorIconsRegular.currencyDollar;
      case DocumentType.certificate:
        return PhosphorIconsRegular.star;
      case DocumentType.photo:
        return PhosphorIconsRegular.image;
      case DocumentType.other:
        return PhosphorIconsRegular.paperclip;
    }
  }
}
