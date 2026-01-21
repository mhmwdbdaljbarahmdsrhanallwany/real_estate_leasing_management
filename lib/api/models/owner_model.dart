class Owner {
  final int ownerId;
  final int? agencyId;
  final String fullName;
  final String? phone;
  final String? email;
  final String? address;
  final DateTime createdAt;

  // الحقول الجديدة
  final String ownerType; // نوع المالك
  final String idType; // نوع الوثيقة
  final String idNumber; // رقم الوثيقة
  final String? nationality;
  final String status; // حالة المالك
  final String? notes;

  // إحصاءات
  final int? buildingsCount;
  final int? unitsCount;
  final double? totalRent;

  Owner({
    required this.ownerId,
    this.agencyId,
    required this.fullName,
    this.phone,
    this.email,
    this.address,
    required this.createdAt,
    required this.ownerType,
    required this.idType,
    required this.idNumber,
    this.nationality,
    required this.status,
    this.notes,
    this.buildingsCount,
    this.unitsCount,
    this.totalRent,
  });

  factory Owner.fromJson(Map<String, dynamic> json) {
    return Owner(
      ownerId: int.parse(json['owner_id'].toString()),
      agencyId: json['agency_id'] != null
          ? int.parse(json['agency_id'].toString())
          : null,
      fullName: json['full_name'],
      phone: json['phone'],
      email: json['email'],
      address: json['address'],
      createdAt: DateTime.parse(json['created_at']),
      ownerType: json['owner_type'],
      idType: json['id_type'],
      idNumber: json['id_number'],
      nationality: json['nationality'],
      status: json['status'] ?? 'active',
      notes: json['notes'],
      buildingsCount: json['buildings_count'] != null
          ? int.parse(json['buildings_count'].toString())
          : null,
      unitsCount: json['units_count'] != null
          ? int.parse(json['units_count'].toString())
          : null,
      totalRent: json['total_rent'] != null
          ? double.parse(json['total_rent'].toString())
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'owner_id': ownerId,
      'agency_id': agencyId,
      'full_name': fullName,
      'phone': phone.toString(),
      'email': email,
      'address': address,
      'owner_type': ownerType,
      'id_type': idType,
      'id_number': idNumber.toString(),
      'nationality': nationality,
      'status': status,
      'notes': notes,
      'created_at': createdAt.toIso8601String(),
    };
  }

  /// 📱 معلومات الاتصال المختصرة
  String get contactInfo {
    if (phone != null && phone!.isNotEmpty) return phone!;
    if (email != null && email!.isNotEmpty) return email!;
    return 'لا يوجد';
  }

  /// 🏢 عدد العقارات
  String get propertiesCountText {
    if (buildingsCount != null && unitsCount != null) {
      return '$buildingsCount عمارة - $unitsCount وحدة';
    }
    return 'غير محدد';
  }

  /// 💰 إجمالي الإيجار
  String get totalRentText {
    if (totalRent != null) return '${totalRent!.toStringAsFixed(2)} ر.س';
    return 'غير محدد';
  }
}
