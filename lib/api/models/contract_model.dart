import 'package:flutter/material.dart';

/// 📜 **نموذج بيانات العقد**
/// يمثل جدول `contracts` في قاعدة البيانات
/// 🔗 يرتبط مع: funaction.dart (لجلب البيانات) وشاشات العقود

class Contract {
  final int contractId;
  final int tenantId;
  final int unitId;
  final DateTime startDate;
  final DateTime endDate;
  final double rentAmount;
  final int gracePeriodDays;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;

  // معلومات إضافية
  final String? tenantName;
  final String? tenantPhone;
  final String? unitNumber;
  final String? buildingName;
  final String? ownerName;
  final double? totalPaid;
  final double? remainingAmount;

  Contract({
    required this.contractId,
    required this.tenantId,
    required this.unitId,
    required this.startDate,
    required this.endDate,
    required this.rentAmount,
    required this.gracePeriodDays,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.tenantName,
    this.tenantPhone,
    this.unitNumber,
    this.buildingName,
    this.ownerName,
    this.totalPaid,
    this.remainingAmount,
  });

  factory Contract.fromJson(Map<String, dynamic> json) {
    return Contract(
      contractId: int.parse(json['contract_id'].toString()),
      tenantId: int.parse(json['tenant_id'].toString()),
      unitId: int.parse(json['unit_id'].toString()),
      startDate: DateTime.parse(json['start_date']),
      endDate: DateTime.parse(json['end_date']),
      rentAmount: double.parse(json['rent_amount'].toString()),
      gracePeriodDays: int.parse(json['grace_period_days'].toString()),
      status: json['status'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      tenantName: json['tenant_name'],
      tenantPhone: json['tenant_phone'],
      unitNumber: json['unit_number'],
      buildingName: json['building_name'],
      ownerName: json['owner_name'],
      totalPaid: json['total_paid'] != null
          ? double.parse(json['total_paid'].toString())
          : null,
      remainingAmount: json['remaining_amount'] != null
          ? double.parse(json['remaining_amount'].toString())
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'contract_id': contractId,
      'tenant_id': tenantId,
      'unit_id': unitId,
      'start_date': startDate.toIso8601String(),
      'end_date': endDate.toIso8601String(),
      'rent_amount': rentAmount,
      'grace_period_days': gracePeriodDays,
      'status': status,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  /// 📅 **مدة العقد بالأشهر**
  int get contractMonths {
    return ((endDate.difference(startDate).inDays) / 30).ceil();
  }

  /// ⏳ **الأيام المتبقية**
  int get daysRemaining {
    final now = DateTime.now();
    return endDate.difference(now).inDays;
  }

  /// 🚨 **حالة الدفع**
  String get paymentStatus {
    if (remainingAmount == null || remainingAmount! <= 0) {
      return 'مكتمل';
    } else if (remainingAmount! < rentAmount) {
      return 'جزئي';
    } else {
      return 'متأخر';
    }
  }

  /// 🎨 **لون حالة العقد**
  Color get statusColor {
    switch (status) {
      case 'active':
        return daysRemaining < 30 ? Colors.orange : Colors.green;
      case 'terminated':
        return Colors.red;
      case 'pending':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  /// 📝 **نص حالة العقد**
  String get statusText {
    switch (status) {
      case 'active':
        return daysRemaining < 30 ? 'ينتهي قريباً' : 'نشط';
      case 'terminated':
        return 'منتهي';
      case 'pending':
        return 'قيد المراجعة';
      default:
        return 'غير معروف';
    }
  }

  /// 💰 **مبلغ الإيجار**
  String get rentText {
    return '${rentAmount.toStringAsFixed(2)} ر.س';
  }

  /// 📅 **تاريخ البداية والنهاية**
  String get dateRange {
    final start = '${startDate.day}/${startDate.month}/${startDate.year}';
    final end = '${endDate.day}/${endDate.month}/${endDate.year}';
    return '$start - $end';
  }

  /// 📞 **معلومات الاتصال**
  String get contactInfo {
    if (tenantPhone != null && tenantPhone!.isNotEmpty) {
      return tenantPhone!;
    }
    return 'لا يوجد';
  }

  /// 🏢 **معلومات الوحدة**
  String get unitInfo {
    if (unitNumber != null && buildingName != null) {
      return '$buildingName - $unitNumber';
    }
    return 'غير محدد';
  }
}
