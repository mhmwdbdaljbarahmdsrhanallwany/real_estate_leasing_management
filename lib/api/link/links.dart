import 'package:flutter/material.dart';

/// 🌐 **ملف روابط الـ API للتطبيق**
/// يحتوي على جميع عناوين نقاط الاتصال (Endpoints) مع الخادم
/// 🔗 يرتبط مع: funaction.dart (لإرسال الطلبات) وكل الشاشات (لجلب البيانات)

class ApiLinks {
  // ⚙إعدادات الخادم
  static const String baseUrl = 'http://10.0.2.2/rental-management_api/api';
  static const int timeoutSeconds = 30;

  // نقاط مصادقة المستخدم
  static const String linklogin = '$baseUrl/auth/login.php';
  static const String register = '$baseUrl/auth/register.php';
  static const String logout = '$baseUrl/auth/logout.php';
  static const String forgotPassword = '$baseUrl/auth/forgot-password.php';
  static const String changePassword = '$baseUrl/auth/change-password.php';

  // 🏢 إدارة المؤسسات
  static const String Getagencies = '$baseUrl/agency/selectagency.php';
  static const String agencyDetails = '$baseUrl/agency/details.php';
  static const String agencySubscriptions = '$baseUrl/agency/subscriptions.php';
  static const String agencyPaySubscription =
      '$baseUrl/agency/pay-subscription.php';
  static const String agencyStatistics = '$baseUrl/agency/statistics.php';

  // 👤 إدارة المستخدمين
  static const String users = '$baseUrl/users.php';
  static const String userProfile = '$baseUrl/user/profile.php';
  static const String updateProfile = '$baseUrl/user/update-profile.php';
  static const String updateProfileImage = '$baseUrl/user/update-image.php';

  // 👥 إدارة الملاك
  static const String Getowners = '$baseUrl/Owner/getallowners.php';
  static const String ownerDetails = '$baseUrl/owner/details.php';
  static const String Deleteowner = '$baseUrl/Owner/deleteOwner.php';
  static const String addOwnerAgent = '$baseUrl/Owner/addOwner.php';

  // 🏢 إدارة العمارات
  static const String buildings = '$baseUrl/buildings.php';
  static const String buildingDetails = '$baseUrl/building/details.php';
  static const String Getbuilding = '$baseUrl/building/getallBuildings.php';
  static const String buildingStatistics = '$baseUrl/building/statistics.php';

  // إدارة الوحدات
  static const String units = '$baseUrl/units.php';
  static const String unitDetails = '$baseUrl/unit/details.php';
  static const String unitTypes = '$baseUrl/unit/types.php';
  static const String updateUnitStatus = '$baseUrl/unit/update-status.php';

  //  إدارة المستأجرين
  static const String tenants = '$baseUrl/tenants.php';
  static const String tenantDetails = '$baseUrl/tenant/details.php';
  static const String tenantContracts = '$baseUrl/tenant/contracts.php';
  static const String tenantResidents = '$baseUrl/tenant/residents.php';

  // إدارة العقود
  static const String contracts = '$baseUrl/contracts.php';
  static const String contractDetails = '$baseUrl/contract/details.php';
  static const String activeContracts = '$baseUrl/contracts/active.php';
  static const String expiredContracts = '$baseUrl/contracts/expired.php';
  static const String renewContract = '$baseUrl/contract/renew.php';
  static const String terminateContract = '$baseUrl/contract/terminate.php';

  // إدارة المدفوعات
  static const String payments = '$baseUrl/payments.php';
  static const String addPayment = '$baseUrl/payment/add.php';
  static const String paymentDetails = '$baseUrl/payment/details.php';
  static const String overduePayments = '$baseUrl/payments/overdue.php';
  static const String paymentStatistics = '$baseUrl/payments/statistics.php';

  // إدارة التأمينات
  static const String deposits = '$baseUrl/deposits.php';
  static const String depositDetails = '$baseUrl/deposit/details.php';
  static const String payDeposit = '$baseUrl/deposit/pay.php';
  static const String refundDeposit = '$baseUrl/deposit/refund.php';
  static const String depositRules = '$baseUrl/deposit/rules.php';

  // إدارة الضامنين
  static const String guarantors = '$baseUrl/guarantors.php';
  static const String guarantorDetails = '$baseUrl/guarantor/details.php';
  static const String contractGuarantors = '$baseUrl/contract/guarantors.php';

  //  إدارة الفحوصات
  static const String inspections = '$baseUrl/inspections.php';
  static const String inspectionDetails = '$baseUrl/inspection/details.php';
  static const String addInspection = '$baseUrl/inspection/add.php';
  static const String inspectionDamages = '$baseUrl/inspection/damages.php';
  static const String addDamage = '$baseUrl/damage/add.php';

  // إدارة تسليم الوحدات
  static const String handoverRequests = '$baseUrl/handover-requests.php';
  static const String createHandover = '$baseUrl/handover/create.php';
  static const String handoverItems = '$baseUrl/handover/items.php';
  static const String contractHandoverItems =
      '$baseUrl/contract/handover-items.php';
  static const String contractReturnItems =
      '$baseUrl/contract/return-items.php';

  // إدارة علاقات العائلة
  static const String familyRelationships = '$baseUrl/family-relationships.php';
  static const String addRelationship = '$baseUrl/relationship/add.php';

  // إدارة الإشعارات
  static const String notifications = '$baseUrl/notifications.php';
  static const String sendNotification = '$baseUrl/notification/send.php';
  static const String markNotificationRead =
      '$baseUrl/notification/mark-read.php';
  static const String notificationTemplates =
      '$baseUrl/notification/templates.php';

  // التقارير والإحصائيات
  static const String reports = '$baseUrl/reports.php';
  static const String financialReport = '$baseUrl/reports/financial.php';
  static const String occupancyReport = '$baseUrl/reports/occupancy.php';
  static const String contractsReport = '$baseUrl/reports/contracts.php';
  static const String paymentsReport = '$baseUrl/reports/payments.php';

  //  الإعدادات العامة
  static const String settings = '$baseUrl/settings.php';
  static const String updateSettings = '$baseUrl/settings/update.php';
  static const String currencies = '$baseUrl/currencies.php';
  static const String languages = '$baseUrl/languages.php';
  static const String timezones = '$baseUrl/timezones.php';
}

//مصنف أنواع الطلبات
enum RequestType { get, post, put, delete, patch }

//*مصنف أدوار المستخدمين
enum UserRole {
  superAdmin('super_admin', 'مدير عام'),
  agencyAdmin('agency_admin', 'مدير مؤسسة'),
  staff('staff', 'موظف'),
  accountant('accountant', 'محاسب'),
  inspector('inspector', 'مفتش');

  final String value;
  final String label;

  const UserRole(this.value, this.label);

  static UserRole fromString(String value) {
    return UserRole.values.firstWhere(
      (role) => role.value == value,
      orElse: () => UserRole.staff,
    );
  }
}

/// 📊 **مصنف حالات العقود**
enum ContractStatus {
  active('active', 'نشط', Colors.green),
  terminated('terminated', 'منتهي', Colors.red),
  pending('pending', 'قيد المراجعة', Colors.orange),
  draft('draft', 'مسودة', Colors.grey);

  final String value;
  final String label;
  final Color color;

  const ContractStatus(this.value, this.label, this.color);
}

// مصنف طرق الدفع
enum PaymentMethod {
  cash('cash', 'نقدي'),
  bank('bank', 'تحويل بنكي'),
  online('online', 'دفع إلكتروني'),
  check('check', 'شيك');

  final String value;
  final String label;

  const PaymentMethod(this.value, this.label);
}
