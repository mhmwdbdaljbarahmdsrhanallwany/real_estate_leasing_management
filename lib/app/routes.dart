import 'package:flutter/material.dart';

import '../screens/agency/agency_home.dart';
import '../screens/auth/forgot_password_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/buildings/add_building.dart';
import '../screens/buildings/buildings_list.dart';
import '../screens/dashboard/dashboard_screen.dart';
import '../screens/dashboard/home_screen.dart';
import '../screens/dashboard/profile_screen.dart';
import '../screens/owners/add_owner.dart';
import '../screens/owners/owners_list.dart';
import '../screens/splash/splash_screen.dart';

///  **ملف الروابط والتنقل**
/// يحتوي على جميع مسارات التطبيق مع أسماء ثابتة
/// يربط مع: app.dart (للتنقل) وجميع الشاشات (للانتقال بينها)

class Routes {
  //  شاشات المصادقة
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';

  //  الشاشة الرئيسية
  static const String dashboard = '/dashboard';
  static const String home = '/home';

  //  إدارة المؤسسات
  static const String agencyHome = '/agency/agency_home';
  static const String agencyDetails = '/agency/details';
  static const String agencySubscriptions = '/agency/subscriptions';
  static const String agencySettings = '/agency/settings';

  //  إدارة الملاك
  static const String ownersList = '/owners/owners_list';
  static const String addOwner = '/owner/add_owner';
  static const String ownerDetails = '/owner/details';

  static const String ownerAgents = '/owner/agents';

  // إدارة العمارات
  static const String buildingsList = '/buildings/buildings_list';
  static const String buildingDetails = '/buildings/building_details';
  static const String addBuilding = '/buildings/add_building';
  static const String buildingMap = '/buildings/map';

  //  إدارة الوحدات
  static const String unitsList = '/units/list';
  static const String unitDetails = '/unit/details';
  static const String addUnit = '/unit/add';
  static const String unitTypes = '/units/types';

  //  إدارة المستأجرين
  static const String tenantsList = '/tenants/list';
  static const String tenantDetails = '/tenant/details';
  static const String addTenant = '/tenant/add';
  static const String tenantResidents = '/tenant/residents';

  // إدارة العقود
  static const String contractsList = '/contracts/list';
  static const String contractDetails = '/contract/details';
  static const String addContract = '/contract/add';
  static const String renewContract = '/contract/renew';

  // إدارة المدفوعات
  static const String paymentsList = '/payments/list';
  static const String paymentDetails = '/payment/details';
  static const String addPayment = '/payment/add';
  static const String overduePayments = '/payments/overdue';

  //  إدارة التأمينات والضامنين
  static const String depositsList = '/deposits/list';
  static const String depositDetails = '/deposit/details';
  static const String guarantorsList = '/guarantors/list';
  static const String addGuarantor = '/guarantor/add';

  //  إدارة الفحوصات
  static const String inspectionsList = '/inspections/list';
  static const String inspectionForm = '/inspection/form';
  static const String damagesList = '/damages/list';

  // إدارة الإشعارات
  static const String notificationsList = '/notifications/list';
  static const String sendNotification = '/notification/send';

  // الإعدادات
  static const String settings = '/settings';
  static const String profile = '/profile';
  static const String changePassword = '/change-password';
  static const String about = '/about';
}

/// **مدير التنقل في التطبيق**
/// مسؤول عن توليد الصفحات عند الطلب
class AppRouter {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  // دالة توليد الصفحات الديناميكية
  /// تستقبل اسم المسار وتعيد الصفحة المناسبة
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // شاشات المصادقة
      case Routes.splash:
        return _buildRoute(const SplashScreen(), settings);

      case Routes.login:
        return _buildRoute(LoginScreen(), settings);

      case Routes.register:
        return _buildRoute(RegisterScreen(), settings);

      case Routes.forgotPassword:
        return _buildRoute(const ForgotPasswordScreen(), settings);

      // الشاشة الرئيسية
      case Routes.dashboard:
        return _buildRoute(DashboardScreen(), settings);

      case Routes.home:
        return _buildRoute(HomeScreen(), settings);

      //  عرض الملاك
      case Routes.ownersList:
        return _buildRoute(OwnersList(), settings);

      //  اظافة مالك
      case Routes.addOwner:
        return _buildRoute(AddOwner(), settings);

      // إدارة العمارات
      case Routes.buildingsList:
        return _buildRoute(const BuildingsListScreen(), settings);

      // عرض العمارات
      // case Routes.buildingDetails:
      //   return _buildRoute(const BuildingDetailsScreen(), settings);

      // عرض العمارات
      case Routes.addBuilding:
        return _buildRoute(const AddBuildingScreen(), settings);

      // الملف الشخصي
      case Routes.profile:
        return _buildRoute(const ProfileScreen(), settings);

      case Routes.agencyHome:
        return _buildRoute(const AgencyHome(), settings);

      // ⚙️ الإعدادات
      //   case Routes.settings:
      //     return _buildRoute(const SettingsScreen(), settings);

      // 🔍 صفحة غير موجودة
      default:
        return _buildRoute(
          Scaffold(
            appBar: AppBar(title: const Text('خطأ 404')),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 20),
                  const Text(
                    'الصفحة غير موجودة',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'المسار: ${settings.name}',
                    style: const TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => navigatorKey.currentState?.pop(),
                    child: const Text('العودة'),
                  ),
                ],
              ),
            ),
          ),
          settings,
        );
    }
  }

  /// دالة مساعدة لبناء صفحة مع انتقال سلس
  static MaterialPageRoute _buildRoute(Widget widget, RouteSettings settings) {
    return MaterialPageRoute(builder: (context) => widget, settings: settings);
  }

  ///  دوال التنقل السريع
  /// تسهل الانتقال بين الصفحات الشائعة

  static void toLogin(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(context, Routes.login, (route) => false);
  }

  static void toDashboard(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(
      context,
      Routes.dashboard,
      (route) => false,
    );
  }

  static void toHome(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(context, Routes.home, (route) => false);
  }

  static void toProfile(BuildContext context) {
    Navigator.pushNamed(context, Routes.profile);
  }

  static void toSettings(BuildContext context) {
    Navigator.pushNamed(context, Routes.settings);
  }

  ///  دالة العودة مع إمكانية تمرير البيانات
  static void pop<T>(BuildContext context, [T? result]) {
    Navigator.of(context).pop(result);
  }

  /// دالة الانتقال مع استبدال الصفحة الحالية
  static Future<T?> pushReplacementNamed<T extends Object?>(
    BuildContext context,
    String routeName, {
    Object? arguments,
  }) {
    return Navigator.pushReplacementNamed(
      context,
      routeName,
      arguments: arguments,
    );
  }

  ///  دالة الانتقال مع إمكانية تمرير البيانات
  static Future<T?> pushNamed<T extends Object?>(
    BuildContext context,
    String routeName, {
    Object? arguments,
  }) {
    return Navigator.pushNamed(context, routeName, arguments: arguments);
  }
}

///  **نموذج البيانات للتنقل**
/// يمكن استخدامه لنقل البيانات بين الصفحات
class RouteArguments {
  final dynamic data;
  final String? title;
  final Map<String, dynamic>? params;

  RouteArguments({this.data, this.title, this.params});
}
