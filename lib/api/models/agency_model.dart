import 'package:flutter/material.dart';

/// 🏢 **نموذج بيانات المؤسسة العقارية**
/// يمثل جدول `agencies` في قاعدة البيانات
/// 🔗 يرتبط مع: funaction.dart (لجلب البيانات) وشاشات المؤسسة

class Agency {
  final int agencyId;
  final String agencyName;
  final String phone;
  final String email;
  final String address;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;

  // حقول إضافية للاشتراكات
  final String? commercialRegistration;
  final String? taxNumber;
  final String? agencyType;
  final String? currency;
  final String? language;
  final String? timezone;

  Agency({
    required this.agencyId,
    required this.agencyName,
    required this.phone,
    required this.email,
    required this.address,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.commercialRegistration,
    this.taxNumber,
    this.agencyType,
    this.currency,
    this.language,
    this.timezone,
  });

  /// 🏭 **تحويل من JSON إلى كائن Agency**
  factory Agency.fromJson(Map<String, dynamic> json) {
    return Agency(
      agencyId: int.parse(json['agency_id'].toString()),
      agencyName: json['agency_name'],
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      address: json['address'] ?? '',
      status: json['status'] ?? 'active',
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      commercialRegistration: json['commercial_registration'],
      taxNumber: json['tax_number'],
      agencyType: json['agency_type'],
      currency: json['currency'],
      language: json['language'],
      timezone: json['timezone'],
    );
  }

  /// 📤 **تحويل من كائن Agency إلى JSON**
  Map<String, dynamic> toJson() {
    return {
      'agency_id': agencyId,
      'agency_name': agencyName,
      'phone': phone,
      'email': email,
      'address': address,
      'status': status,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'commercial_registration': commercialRegistration,
      'tax_number': taxNumber,
      'agency_type': agencyType,
      'currency': currency,
      'language': language,
      'timezone': timezone,
    };
  }

  /// 🎨 **لون الحالة**
  Color get statusColor {
    switch (status) {
      case 'active':
        return Colors.green;
      case 'suspended':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  /// 📝 **نص الحالة**
  String get statusText {
    switch (status) {
      case 'active':
        return 'نشطة';
      case 'suspended':
        return 'موقفة';
      default:
        return 'غير معروفة';
    }
  }

  /// 📅 **تاريخ الإنشاء بصيغة عربية**
  String get formattedCreatedAt {
    return '${createdAt.day}/${createdAt.month}/${createdAt.year}';
  }
}

/// 💳 **نموذج اشتراك المؤسسة**
/// يمثل جدول `agency_subscriptions` في قاعدة البيانات
class AgencySubscription {
  final int subscriptionId;
  final int agencyId;
  final DateTime monthYear;
  final double amountDue;
  final double amountPaid;
  final String paymentStatus;
  final DateTime? paymentDate;
  final String? notes;
  final DateTime createdAt;

  AgencySubscription({
    required this.subscriptionId,
    required this.agencyId,
    required this.monthYear,
    required this.amountDue,
    required this.amountPaid,
    required this.paymentStatus,
    this.paymentDate,
    this.notes,
    required this.createdAt,
  });

  factory AgencySubscription.fromJson(Map<String, dynamic> json) {
    return AgencySubscription(
      subscriptionId: int.parse(json['subscription_id'].toString()),
      agencyId: int.parse(json['agency_id'].toString()),
      monthYear: DateTime.parse(json['month_year']),
      amountDue: double.parse(json['amount_due'].toString()),
      amountPaid: double.parse(json['amount_paid'].toString()),
      paymentStatus: json['payment_status'],
      paymentDate: json['payment_date'] != null
          ? DateTime.parse(json['payment_date'])
          : null,
      notes: json['notes'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  /// 💰 **المبلغ المتبقي**
  double get remainingAmount => amountDue - amountPaid;

  /// 📊 **نسبة الدفع**
  double get paymentPercentage {
    if (amountDue == 0) return 0;
    return (amountPaid / amountDue) * 100;
  }

  /// 🎨 **لون حالة الدفع**
  Color get statusColor {
    switch (paymentStatus) {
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

  /// 📝 **نص حالة الدفع**
  String get statusText {
    switch (paymentStatus) {
      case 'paid':
        return 'مدفوع';
      case 'partial':
        return 'مدفوع جزئياً';
      case 'unpaid':
        return 'غير مدفوع';
      default:
        return 'غير معروف';
    }
  }

  /// 📅 **الشهر بالسنة**
  String get monthYearText {
    final monthNames = [
      'يناير',
      'فبراير',
      'مارس',
      'أبريل',
      'مايو',
      'يونيو',
      'يوليو',
      'أغسطس',
      'سبتمبر',
      'أكتوبر',
      'نوفمبر',
      'ديسمبر',
    ];
    return '${monthNames[monthYear.month - 1]} ${monthYear.year}';
  }
}
