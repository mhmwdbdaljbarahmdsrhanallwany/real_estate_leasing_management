import 'package:flutter/material.dart';
import 'package:untitled1/app/routes.dart';
import 'package:untitled1/screens/dashboard/profile_screen.dart';

import '../../main.dart';
import 'home_screen.dart';
import 'notifications_screen.dart';

/// شاشة لوحة التحكم الرئيسية (Stateless)
/// ملاحظة: نستخدم ValueNotifier للتحكم بالصفحة الحالية بدل setState
class DashboardScreen extends StatelessWidget {
  DashboardScreen({Key? key}) : super(key: key);

  // دالة تسجيل الخروج
  Future<void> logout(BuildContext context) async {
    // جلب SharedPreferences

    // مسح جميع البيانات المخزنة
    await sharedPref.clear();

    // عرض رسالة للمستخدم (اختياري)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("تم تسجيل الخروج بنجاح"),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );

    // الانتقال لشاشة تسجيل الدخول
    Future.delayed(Duration(seconds: 2), () {
      Navigator.pushNamedAndRemoveUntil(
        context,
        Routes.login,
        (route) => false, // هذا يزيل كل الشاشات السابقة
      );
    });
  }

  /// مفتاح للتحكم بالـ Scaffold وفتح الـ Drawer
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  /// ValueNotifier لتغيير الصفحة الحالية
  final ValueNotifier<int> _currentIndex = ValueNotifier<int>(0);

  /// قائمة الشاشات
  final List<Widget> _screens = [
    HomeScreen(),
    const NotificationsScreen(),
    const ProfileScreen(),
  ];

  /// عناصر الـ BottomNavigationBar
  final List<BottomNavigationBarItem> _bottomNavItems = const [
    BottomNavigationBarItem(
      icon: Icon(Icons.home_outlined),
      activeIcon: Icon(Icons.home),
      label: 'الرئيسية',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.notifications_outlined),
      activeIcon: Icon(Icons.notifications),
      label: 'الإشعارات',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.person_outline),
      activeIcon: Icon(Icons.person),
      label: 'الملف الشخصي',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: _currentIndex,
      builder: (context, index, _) {
        return Scaffold(
          key: _scaffoldKey,

          /// AppBar ديناميكي حسب الصفحة
          appBar: AppBar(
            title: Text(
              _getAppBarTitle(index),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            backgroundColor: Colors.white,
            elevation: 1,
            centerTitle: true,
            actions: [
              if (index == 0)
                IconButton(
                  icon: const Icon(Icons.search, color: Colors.blue),
                  onPressed: () => _search(context),
                ),
              if (index == 2)
                IconButton(
                  icon: const Icon(Icons.settings_outlined, color: Colors.blue),
                  onPressed: () => _goToSettings(context),
                ),
            ],
            leading: IconButton(
              icon: const Icon(Icons.menu, color: Colors.blue),
              onPressed: () => _scaffoldKey.currentState?.openDrawer(),
            ),
          ),

          /// Drawer
          drawer: _buildDrawer(context),

          /// الجسم الرئيسي
          body: _screens[index],

          /// BottomNavigationBar
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: index,
            onTap: (i) => _currentIndex.value = i,
            items: _bottomNavItems,
            backgroundColor: Colors.white,
            selectedItemColor: Colors.blue,
            unselectedItemColor: Colors.grey,
            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500),
            type: BottomNavigationBarType.fixed,
            elevation: 8,
          ),

          /// زر الإضافة السريع في الصفحة الرئيسية فقط
          floatingActionButton: index == 0
              ? _buildFloatingActionButton(context)
              : null,
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
        );
      },
    );
  }

  /// عنوان AppBar حسب الصفحة
  String _getAppBarTitle(int index) {
    switch (index) {
      case 0:
        return 'الرئيسية';
      case 1:
        return 'الإشعارات';
      case 2:
        return 'الملف الشخصي';
      default:
        return 'لوحة التحكم';
    }
  }

  /// Drawer
  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // رأس Drawer
          DrawerHeader(
            decoration: const BoxDecoration(color: Colors.blue),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: const [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 40, color: Colors.blue),
                ),
                SizedBox(height: 10),
                Text(
                  'شركة الأمل العقارية',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'admin@al-amal.com',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),

          _buildDrawerItem(context, Icons.dashboard, 'لوحة التحكم', () {
            Navigator.pop(context);
            _currentIndex.value = 0;
          }),
          _buildDrawerItem(
            context,
            Icons.business,
            'المؤسسة',
            () => _goToAgency(context),
          ),
          _buildDrawerItem(
            context,
            Icons.people,
            'الملاك',
            () => _goToOwners(context),
          ),
          _buildDrawerItem(
            context,
            Icons.apartment,
            'العمارات',
            () => _goTobuildingsList(context),
          ),
          _buildDrawerItem(
            context,
            Icons.home_work,
            'الوحدات',
            () => _goToUnits(context),
          ),
          _buildDrawerItem(
            context,
            Icons.people_alt,
            'المستأجرين',
            () => _goToTenants(context),
          ),
          _buildDrawerItem(
            context,
            Icons.contrast,
            'العقود',
            () => _goToContracts(context),
          ),
          _buildDrawerItem(
            context,
            Icons.payments,
            'المدفوعات',
            () => _goToPayments(context),
          ),
          _buildDrawerItem(
            context,
            Icons.security,
            'التأمينات',
            () => _goToDeposits(context),
          ),
          const Divider(),
          _buildDrawerItem(
            context,
            Icons.settings,
            'الإعدادات',
            () => _goToSettings(context),
          ),
          _buildDrawerItem(
            context,
            Icons.help_outline,
            'المساعدة',
            () => _goToHelp(context),
          ),
          _buildDrawerItem(
            context,
            Icons.logout,
            'تسجيل الخروج',
            () => logout(context),
          ),
        ],
      ),
    );
  }

  /// عنصر Drawer
  Widget _buildDrawerItem(
    BuildContext context,
    IconData icon,
    String title,
    VoidCallback onTap,
  ) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue),
      title: Text(title),
      onTap: onTap,
      hoverColor: Colors.blue.withOpacity(0.1),
    );
  }

  /// زر الإضافة السريع
  Widget _buildFloatingActionButton(BuildContext context) {
    return FloatingActionButton(
      onPressed: () => _showQuickActions(context),
      child: const Icon(Icons.add, size: 30),
      backgroundColor: Colors.blue,
      elevation: 4,
    );
  }

  /// مثال على زر البحث
  void _search(BuildContext context) {
    print('فتح شاشة البحث');
  }

  /// Drawer التنقل
  void _goToAgency(BuildContext context) =>
      Navigator.pushNamed(context, Routes.agencyHome);
  void _goToOwners(BuildContext context) =>
      Navigator.pushNamed(context, Routes.ownersList);
  void _goToBuildings(BuildContext context) =>
      Navigator.pushNamed(context, Routes.buildingsList);
  void _goToUnits(BuildContext context) =>
      Navigator.pushNamed(context, Routes.unitsList);
  void _goToTenants(BuildContext context) =>
      Navigator.pushNamed(context, Routes.tenantsList);
  void _goTobuildingsList(BuildContext context) =>
      Navigator.pushNamed(context, Routes.buildingsList);
  void _goToContracts(BuildContext context) =>
      Navigator.pushNamed(context, Routes.contractsList);
  void _goToPayments(BuildContext context) =>
      Navigator.pushNamed(context, Routes.paymentsList);
  void _goToDeposits(BuildContext context) =>
      Navigator.pushNamed(context, Routes.depositsList);
  void _goToSettings(BuildContext context) =>
      Navigator.pushNamed(context, Routes.settings);
  void _goToHelp(BuildContext context) => print('فتح شاشة المساعدة');
  Future<void> _logout(BuildContext context) async {
    // حذف جميع البيانات المخزنة
    await sharedPref.clear();

    // الانتقال إلى صفحة تسجيل الدخول
    Navigator.pushNamedAndRemoveUntil(
      context,
      Routes.login,
      (route) => false, // حذف كل الصفحات السابقة
    );
  }

  /// قائمة الإضافة السريع (Bottom Sheet)
  void _showQuickActions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'إضافة سريعة',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 20,
                runSpacing: 15,
                children: [
                  _buildQuickActionButton(
                    context,
                    Icons.person_add,
                    'مستأجر جديد',
                    () => Navigator.pushNamed(context, Routes.addTenant),
                  ),
                  _buildQuickActionButton(
                    context,
                    Icons.contrast,
                    'عقد جديد',
                    () => Navigator.pushNamed(context, Routes.addContract),
                  ),
                  _buildQuickActionButton(
                    context,
                    Icons.payments,
                    'دفعة جديدة',
                    () => Navigator.pushNamed(context, Routes.addPayment),
                  ),
                  _buildQuickActionButton(
                    context,
                    Icons.home_work,
                    'وحدة جديدة',
                    () => Navigator.pushNamed(context, Routes.addUnit),
                  ),
                  _buildQuickActionButton(
                    context,
                    Icons.business,
                    'عمارة جديدة',
                    () => Navigator.pushNamed(context, Routes.addBuilding),
                  ),
                  _buildQuickActionButton(
                    context,
                    Icons.people,
                    'مالك جديد',
                    () => Navigator.pushNamed(context, Routes.addOwner),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('إلغاء'),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildQuickActionButton(
    BuildContext context,
    IconData icon,
    String label,
    VoidCallback onTap,
  ) {
    return SizedBox(
      width: 100,
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(icon, color: Colors.blue, size: 30),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
