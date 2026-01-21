import 'package:flutter/material.dart';

/// 🏢 **نموذج بيانات العمارة**
/// يمثل جدول `buildings` في قاعدة البيانات
/// 🔗 يرتبط مع: funaction.dart (لجلب البيانات) وشاشات العمارات

class Building {
  final int buildingId;
  final int ownerId;
  final int? agencyId;
  final String buildingName;
  final String? addressLine1;
  final String? addressLine2;
  final String? city;
  final String? state;
  final String? postalCode;
  final String? country;
  final double? latitude;
  final double? longitude;
  final int? numberOfFloors;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  // إحصاءات
  final int? totalUnits;
  final int? occupiedUnits;
  final int? availableUnits;

  Building({
    required this.buildingId,
    required this.ownerId,
    this.agencyId,
    required this.buildingName,
    this.addressLine1,
    this.addressLine2,
    this.city,
    this.state,
    this.postalCode,
    this.country,
    this.latitude,
    this.longitude,
    this.numberOfFloors,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
    this.totalUnits,
    this.occupiedUnits,
    this.availableUnits,
  });

  factory Building.fromJson(Map<String, dynamic> json) {
    return Building(
      buildingId: int.parse(json['building_id'].toString()),
      ownerId: int.parse(json['owner_id'].toString()),
      agencyId: json['agency_id'] != null
          ? int.parse(json['agency_id'].toString())
          : null,
      buildingName: json['building_name'],
      addressLine1: json['address_line1'],
      addressLine2: json['address_line2'],
      city: json['city'],
      state: json['state'],
      postalCode: json['postal_code'],
      country: json['country'],
      latitude: json['latitude'] != null
          ? double.parse(json['latitude'].toString())
          : null,
      longitude: json['longitude'] != null
          ? double.parse(json['longitude'].toString())
          : null,
      numberOfFloors: json['number_of_floors'] != null
          ? int.parse(json['number_of_floors'].toString())
          : null,
      notes: json['notes'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      totalUnits: json['total_units'] != null
          ? int.parse(json['total_units'].toString())
          : null,
      occupiedUnits: json['occupied_units'] != null
          ? int.parse(json['occupied_units'].toString())
          : null,
      availableUnits: json['available_units'] != null
          ? int.parse(json['available_units'].toString())
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'building_id': buildingId,
      'owner_id': ownerId,
      'agency_id': agencyId,
      'building_name': buildingName,
      'address_line1': addressLine1,
      'address_line2': addressLine2,
      'city': city,
      'state': state,
      'postal_code': postalCode,
      'country': country,
      'latitude': latitude,
      'longitude': longitude,
      'number_of_floors': numberOfFloors,
      'notes': notes,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  /// 📍 **العنوان الكامل**
  String get fullAddress {
    final parts = [
      addressLine1,
      addressLine2,
      city,
      state,
      country,
    ].where((part) => part != null && part.isNotEmpty).toList();

    return parts.join('، ');
  }

  /// 🗺️ **إحداثيات الموقع**
  bool get hasLocation => latitude != null && longitude != null;

  /// 📊 **نسبة الإشغال**
  double get occupancyRate {
    if (totalUnits == null || totalUnits == 0) return 0;
    if (occupiedUnits == null) return 0;
    return (occupiedUnits! / totalUnits!) * 100;
  }

  /// 🎨 **لون نسبة الإشغال**
  Color get occupancyColor {
    if (occupancyRate >= 90) return Colors.green;
    if (occupancyRate >= 70) return Colors.blue;
    if (occupancyRate >= 50) return Colors.orange;
    return Colors.red;
  }

  /// 🏢 **معلومات الطوابق**
  String get floorsInfo {
    if (numberOfFloors != null) {
      return '$numberOfFloors طابق${numberOfFloors! > 1 ? 'اً' : ''}';
    }
    return 'غير محدد';
  }

  /// 🏠 **معلومات الوحدات**
  String get unitsInfo {
    if (totalUnits != null) {
      return '$totalUnits وحدة';
    }
    return 'غير محدد';
  }

  /// 📈 **معلومات الإشغال**
  String get occupancyInfo {
    if (totalUnits != null && occupiedUnits != null) {
      return '${occupiedUnits!}/$totalUnits مشغولة (${occupancyRate.toStringAsFixed(1)}%)';
    }
    return 'غير محدد';
  }
}
