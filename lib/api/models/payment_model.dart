import 'package:flutter/material.dart';

/// 💰 **نموذج بيانات الدفعة**
/// يمثل جدول `payments` في قاعدة البيانات
/// 🔗 يرتبط مع: funaction.dart (لجلب البيانات) وشاشات المدفوعات

class Payment {
  final int paymentId;
  final int contractId;
  final DateTime paymentDate;
  final double amount;
  final String method;
  final String? notes;
  final DateTime createdAt;

  // معلومات إضافية
  final String? tenantName;
  final String? unitNumber;
  final String? buildingName;
  final double? contractRent;

  Payment({
    required this.paymentId,
    required this.contractId,
    required this.paymentDate,
    required this.amount,
    required this.method,
    this.notes,
    required this.createdAt,
    this.tenantName,
    this.unitNumber,
    this.buildingName,
    this.contractRent,
  });

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      paymentId: int.parse(json['payment_id'].toString()),
      contractId: int.parse(json['contract_id'].toString()),
      paymentDate: DateTime.parse(json['payment_date']),
      amount: double.parse(json['amount'].toString()),
      method: json['method'],
      notes: json['notes'],
      createdAt: DateTime.parse(json['created_at']),
      tenantName: json['tenant_name'],
      unitNumber: json['unit_number'],
      buildingName: json['building_name'],
      contractRent: json['contract_rent'] != null
          ? double.parse(json['contract_rent'].toString())
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'payment_id': paymentId,
      'contract_id': contractId,
      'payment_date': paymentDate.toIso8601String(),
      'amount': amount,
      'method': method,
      'notes': notes,
      'created_at': createdAt.toIso8601String(),
    };
  }

  /// 💳 **طريقة الدفع**
  String get methodText {
    switch (method) {
      case 'cash':
        return 'نقدي';
      case 'bank':
        return 'تحويل بنكي';
      case 'online':
        return 'دفع إلكتروني';
      case 'check':
        return 'شيك';
      default:
        return method;
    }
  }

  /// 🎨 **لون طريقة الدفع**
  Color get methodColor {
    switch (method) {
      case 'cash':
        return Colors.green;
      case 'bank':
        return Colors.blue;
      case 'online':
        return Colors.purple;
      case 'check':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  /// 💰 **مبلغ الدفعة**
  String get amountText {
    return '${amount.toStringAsFixed(2)} ر.س';
  }

  /// 📅 **تاريخ الدفع**
  String get dateText {
    return '${paymentDate.day}/${paymentDate.month}/${paymentDate.year}';
  }

  /// 👤 **اسم المستأجر**
  String get tenantText {
    return tenantName ?? 'غير معروف';
  }

  /// 🏢 **معلومات الوحدة**
  String get unitInfo {
    if (unitNumber != null && buildingName != null) {
      return '$buildingName - $unitNumber';
    }
    return 'غير محدد';
  }

  /// 📊 **نسبة الدفع من الإيجار**
  String get paymentPercentage {
    if (contractRent != null && contractRent! > 0) {
      final percentage = (amount / contractRent!) * 100;
      return '${percentage.toStringAsFixed(1)}%';
    }
    return 'غير محدد';
  }
}

/// 🛡️ **نموذج تأمين المستأجر**
/// يمثل جدول `tenant_deposits` في قاعدة البيانات
class TenantDeposit {
  final int depositId;
  final int contractId;
  final double monthlyRent;
  final int depositMonths;
  final double depositAmount;
  final double paidAmount;
  final String status;
  final DateTime? paidDate;
  final String? notes;

  TenantDeposit({
    required this.depositId,
    required this.contractId,
    required this.monthlyRent,
    required this.depositMonths,
    required this.depositAmount,
    required this.paidAmount,
    required this.status,
    this.paidDate,
    this.notes,
  });

  factory TenantDeposit.fromJson(Map<String, dynamic> json) {
    return TenantDeposit(
      depositId: int.parse(json['deposit_id'].toString()),
      contractId: int.parse(json['contract_id'].toString()),
      monthlyRent: double.parse(json['monthly_rent'].toString()),
      depositMonths: int.parse(json['deposit_months'].toString()),
      depositAmount: double.parse(json['deposit_amount'].toString()),
      paidAmount: double.parse(json['paid_amount'].toString()),
      status: json['status'],
      paidDate: json['paid_date'] != null
          ? DateTime.parse(json['paid_date'])
          : null,
      notes: json['notes'],
    );
  }

  /// 💰 **المبلغ المتبقي**
  double get remainingAmount => depositAmount - paidAmount;

  /// 📊 **نسبة الدفع**
  double get paymentPercentage {
    if (depositAmount == 0) return 0;
    return (paidAmount / depositAmount) * 100;
  }

  /// 🎨 **لون الحالة**
  Color get statusColor {
    switch (status) {
      case 'paid':
        return Colors.green;
      case 'partial':
        return Colors.orange;
      case 'unpaid':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  /// 📝 **نص الحالة**
  String get statusText {
    switch (status) {
      case 'paid':
        return 'مكتمل';
      case 'partial':
        return 'جزئي';
      case 'unpaid':
        return 'غير مدفوع';
      default:
        return 'غير معروف';
    }
  }
}
