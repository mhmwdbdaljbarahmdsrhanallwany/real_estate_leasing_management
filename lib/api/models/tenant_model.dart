/// 👨‍👩‍👧‍👦 **نموذج بيانات المستأجر**
/// يمثل جدول `tenants` في قاعدة البيانات
/// 🔗 يرتبط مع: funaction.dart (لجلب البيانات) وشاشات المستأجرين

class Tenant {
  final int tenantId;
  final String fullName;
  final String? phone;
  final String? email;
  final String? idNumber;
  final String? address;
  final DateTime createdAt;

  // إحصاءات
  final int? activeContracts;
  final double? totalRent;
  final DateTime? lastPaymentDate;

  Tenant({
    required this.tenantId,
    required this.fullName,
    this.phone,
    this.email,
    this.idNumber,
    this.address,
    required this.createdAt,
    this.activeContracts,
    this.totalRent,
    this.lastPaymentDate,
  });

  factory Tenant.fromJson(Map<String, dynamic> json) {
    return Tenant(
      tenantId: int.parse(json['tenant_id'].toString()),
      fullName: json['full_name'],
      phone: json['phone'],
      email: json['email'],
      idNumber: json['id_number'],
      address: json['address'],
      createdAt: DateTime.parse(json['created_at']),
      activeContracts: json['active_contracts'] != null
          ? int.parse(json['active_contracts'].toString())
          : null,
      totalRent: json['total_rent'] != null
          ? double.parse(json['total_rent'].toString())
          : null,
      lastPaymentDate: json['last_payment_date'] != null
          ? DateTime.parse(json['last_payment_date'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'tenant_id': tenantId,
      'full_name': fullName,
      'phone': phone,
      'email': email,
      'id_number': idNumber,
      'address': address,
      'created_at': createdAt.toIso8601String(),
    };
  }

  /// 📱 **معلومات الاتصال**
  String get contactInfo {
    if (phone != null && phone!.isNotEmpty) {
      return phone!;
    }
    if (email != null && email!.isNotEmpty) {
      return email!;
    }
    return 'لا يوجد';
  }

  /// 📜 **عدد العقود النشطة**
  String get contractsText {
    if (activeContracts != null) {
      return '$activeContracts عقد${activeContracts! > 1 ? 'ود' : ''} نشطة';
    }
    return 'لا يوجد عقود';
  }

  /// 💰 **إجمالي الإيجار**
  String get totalRentText {
    if (totalRent != null) {
      return '${totalRent!.toStringAsFixed(2)} ر.س';
    }
    return 'غير محدد';
  }

  /// 📅 **آخر دفعة**
  String get lastPaymentText {
    if (lastPaymentDate == null) return 'لا يوجد مدفوعات';

    final now = DateTime.now();
    final difference = now.difference(lastPaymentDate!);

    if (difference.inDays > 30) {
      return 'منذ أكثر من شهر';
    } else if (difference.inDays > 0) {
      return 'قبل ${difference.inDays} يوم';
    } else {
      return 'اليوم';
    }
  }
}

/// 👨‍👩‍👧‍👦 **نموذج ساكن الوحدة**
/// يمثل جدول `unit_residents` في قاعدة البيانات
class UnitResident {
  final int residentId;
  final int unitId;
  final int tenantId;
  final int relationshipId;
  final String fullName;
  final String? gender;
  final DateTime? birthDate;

  // معلومات إضافية
  final String? relationshipName;
  final String? unitNumber;

  UnitResident({
    required this.residentId,
    required this.unitId,
    required this.tenantId,
    required this.relationshipId,
    required this.fullName,
    this.gender,
    this.birthDate,
    this.relationshipName,
    this.unitNumber,
  });

  factory UnitResident.fromJson(Map<String, dynamic> json) {
    return UnitResident(
      residentId: int.parse(json['resident_id'].toString()),
      unitId: int.parse(json['unit_id'].toString()),
      tenantId: int.parse(json['tenant_id'].toString()),
      relationshipId: int.parse(json['relationship_id'].toString()),
      fullName: json['full_name'],
      gender: json['gender'],
      birthDate: json['birth_date'] != null
          ? DateTime.parse(json['birth_date'])
          : null,
      relationshipName: json['relationship_name'],
      unitNumber: json['unit_number'],
    );
  }

  /// 👫 **نوع العلاقة**
  String get relationshipText {
    return relationshipName ?? 'غير معروف';
  }

  /// 🎂 **العمر**
  String get ageText {
    if (birthDate == null) return 'غير معروف';

    final now = DateTime.now();
    int age = now.year - birthDate!.year;

    if (now.month < birthDate!.month ||
        (now.month == birthDate!.month && now.day < birthDate!.day)) {
      age--;
    }

    return '$age سنة';
  }

  /// 🚻 **النوع**
  String get genderText {
    switch (gender) {
      case 'male':
        return 'ذكر';
      case 'female':
        return 'أنثى';
      default:
        return 'غير محدد';
    }
  }
}
