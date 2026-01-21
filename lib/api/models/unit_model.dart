import 'package:flutter/material.dart';

/// 🏠 **نموذج بيانات الوحدة**
/// يمثل جدول `units` في قاعدة البيانات
/// 🔗 يرتبط مع: funaction.dart (لجلب البيانات) وشاشات الوحدات

class UnitType {
  final int typeId;
  final String name;
  final String? description;
  final DateTime createdAt;

  UnitType({
    required this.typeId,
    required this.name,
    this.description,
    required this.createdAt,
  });

  factory UnitType.fromJson(Map<String, dynamic> json) {
    return UnitType(
      typeId: int.parse(json['type_id'].toString()),
      name: json['name'],
      description: json['description'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}

class Unit {
  final int unitId;
  final int buildingId;
  final int? typeId;
  final String unitNumber;
  final int? floor;
  final double? size;
  final String status;
  final String? notes;
  final DateTime createdAt;

  // معلومات إضافية
  final String? buildingName;
  final String? ownerName;
  final double? currentRent;
  final String? tenantName;

  Unit({
    required this.unitId,
    required this.buildingId,
    this.typeId,
    required this.unitNumber,
    this.floor,
    this.size,
    required this.status,
    this.notes,
    required this.createdAt,
    this.buildingName,
    this.ownerName,
    this.currentRent,
    this.tenantName,
  });

  factory Unit.fromJson(Map<String, dynamic> json) {
    return Unit(
      unitId: int.parse(json['unit_id'].toString()),
      buildingId: int.parse(json['building_id'].toString()),
      typeId: json['type_id'] != null
          ? int.parse(json['type_id'].toString())
          : null,
      unitNumber: json['unit_number'],
      floor: json['floor'] != null ? int.parse(json['floor'].toString()) : null,
      size: json['size'] != null ? double.parse(json['size'].toString()) : null,
      status: json['status'],
      notes: json['notes'],
      createdAt: DateTime.parse(json['created_at']),
      buildingName: json['building_name'],
      ownerName: json['owner_name'],
      currentRent: json['current_rent'] != null
          ? double.parse(json['current_rent'].toString())
          : null,
      tenantName: json['tenant_name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'unit_id': unitId,
      'building_id': buildingId,
      'type_id': typeId,
      'unit_number': unitNumber,
      'floor': floor,
      'size': size,
      'status': status,
      'notes': notes,
      'created_at': createdAt.toIso8601String(),
    };
  }

  /// 🎨 **لون الحالة**
  Color get statusColor {
    switch (status) {
      case 'available':
        return Colors.green;
      case 'occupied':
        return Colors.blue;
      case 'maintenance':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  /// 📝 **نص الحالة**
  String get statusText {
    switch (status) {
      case 'available':
        return 'متاحة';
      case 'occupied':
        return 'مشغولة';
      case 'maintenance':
        return 'صيانة';
      default:
        return 'غير معروفة';
    }
  }

  /// 🏢 **رقم الطابق**
  String get floorText {
    if (floor != null) {
      return 'الطابق $floor';
    }
    return 'غير محدد';
  }

  /// 📏 **المساحة**
  String get sizeText {
    if (size != null) {
      return '${size!.toStringAsFixed(1)} م²';
    }
    return 'غير محدد';
  }

  /// 💰 **الإيجار الحالي**
  String get rentText {
    if (currentRent != null) {
      return '${currentRent!.toStringAsFixed(2)} ر.س';
    }
    return 'غير محدد';
  }

  /// 👤 **المستأجر الحالي**
  String get tenantText {
    if (tenantName != null && tenantName!.isNotEmpty) {
      return tenantName!;
    }
    return 'لا يوجد';
  }
}
