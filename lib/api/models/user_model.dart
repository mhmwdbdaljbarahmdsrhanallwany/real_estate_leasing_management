import 'package:flutter/material.dart';

/// 👤 **نموذج بيانات المستخدم**
/// يمثل جدول `users` في قاعدة البيانات
/// 🔗 يرتبط مع: funaction.dart (لجلب البيانات) وشاشات المستخدمين

class User {
  final int userId;
  final int? agencyId;
  final String name;
  final String email;
  final String password;
  final String role;
  final DateTime createdAt;

  // حقول إضافية
  final String? phone;
  final String? profileImage;
  final String? status;
  final DateTime? lastLogin;

  User({
    required this.userId,
    this.agencyId,
    required this.name,
    required this.email,
    required this.password,
    required this.role,
    required this.createdAt,
    this.phone,
    this.profileImage,
    this.status,
    this.lastLogin,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      userId: int.parse(json['user_id'].toString()),
      agencyId: json['agency_id'] != null
          ? int.parse(json['agency_id'].toString())
          : null,
      name: json['name'],
      email: json['email'],
      password: json['password'] ?? '',
      role: json['role'],
      createdAt: DateTime.parse(json['created_at']),
      phone: json['phone'],
      profileImage: json['profile_image'],
      status: json['status'],
      lastLogin: json['last_login'] != null
          ? DateTime.parse(json['last_login'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'agency_id': agencyId,
      'name': name,
      'email': email,
      'password': password,
      'role': role,
      'created_at': createdAt.toIso8601String(),
      'phone': phone,
      'profile_image': profileImage,
      'status': status,
      'last_login': lastLogin?.toIso8601String(),
    };
  }

  /// 👑 **نص الدور**
  String get roleText {
    switch (role) {
      case 'super_admin':
        return 'مدير عام';
      case 'agency_admin':
        return 'مدير مؤسسة';
      case 'staff':
        return 'موظف';
      case 'accountant':
        return 'محاسب';
      case 'inspector':
        return 'مفتش';
      default:
        return 'مستخدم';
    }
  }

  /// 🎨 **لون الدور**
  Color get roleColor {
    switch (role) {
      case 'super_admin':
        return Colors.red;
      case 'agency_admin':
        return Colors.blue;
      case 'staff':
        return Colors.green;
      case 'accountant':
        return Colors.purple;
      case 'inspector':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  /// 📱 **معلومات الاتصال**
  String get contactInfo {
    if (phone != null && phone!.isNotEmpty) {
      return phone!;
    }
    return email;
  }

  /// 🕒 **آخر دخول بصيغة مقروءة**
  String get lastLoginText {
    if (lastLogin == null) return 'لم يسجل دخولاً';

    final now = DateTime.now();
    final difference = now.difference(lastLogin!);

    if (difference.inDays > 365) {
      return 'قبل أكثر من سنة';
    } else if (difference.inDays > 30) {
      final months = (difference.inDays / 30).floor();
      return 'قبل $months شهر${months > 1 ? 'ين' : ''}';
    } else if (difference.inDays > 0) {
      return 'قبل ${difference.inDays} يوم${difference.inDays > 1 ? 'ين' : ''}';
    } else if (difference.inHours > 0) {
      return 'قبل ${difference.inHours} ساعة${difference.inHours > 1 ? 'ات' : ''}';
    } else if (difference.inMinutes > 0) {
      return 'قبل ${difference.inMinutes} دقيقة';
    } else {
      return 'الآن';
    }
  }
}
