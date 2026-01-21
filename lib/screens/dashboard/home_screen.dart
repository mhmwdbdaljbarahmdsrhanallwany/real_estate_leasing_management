import 'package:flutter/material.dart';

import '../../main.dart';

// شاشة الرئيسية
// الوظيفة: عرض نظرة عامة على النظام والإحصائيات
// تعرض: إحصائيات سريعة، تنبيهات، عقود منتهية، مدفوعات متأخرة

class HomeScreen extends StatelessWidget {
  HomeScreen({Key? key}) : super(key: key);
  String username = sharedPref.getString('username') ?? 'اسم المستخدم';
  String email = sharedPref.getString('email') ?? 'البريد الإلكتروني';
  String phone = sharedPref.getString('phone') ?? 'رقم الهاتف';
  String role = sharedPref.getString('role') ?? 'الدور';
  String date = sharedPref.getString('created_at') ?? 'الدور';

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ترحيب
          _buildWelcomeSection(),

          SizedBox(height: 24),

          // بطاقات الإحصائيات السريعة
          Text(
            'نظرة عامة',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          _buildStatsGrid(),

          SizedBox(height: 24),

          // التنبيهات والتحذيرات
          Text(
            'التنبيهات المهمة',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          _buildAlertsSection(),

          SizedBox(height: 24),

          // العقود القريبة من الانتهاء
          Text(
            'العقود القريبة من الانتهاء',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          _buildExpiringContracts(),

          SizedBox(height: 24),

          // المدفوعات المتأخرة
          Text(
            'المدفوعات المتأخرة',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          _buildOverduePayments(),

          SizedBox(height: 40),
        ],
      ),
    );
  }

  // قسم الترحيب
  Widget _buildWelcomeSection() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Expanded(
            child: FutureBuilder(
              future: sharedPref.reload(),
              builder: (context, snapshot) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'مرحباً بك، $username',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade900,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'إدارة العقارات بكفاءة وسهولة',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade700,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'الأربعاء،  نوفمبر$date ',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Icon(Icons.business, size: 40, color: Colors.blue),
          ),
        ],
      ),
    );
  }

  // شبكة الإحصائيات
  Widget _buildStatsGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.2,
      children: [
        _buildStatCard(
          title: 'العقود النشطة',
          value: '24',
          icon: Icons.contrast,
          color: Colors.green,
          change: '+2',
        ),
        _buildStatCard(
          title: 'المستأجرين',
          value: '18',
          icon: Icons.people,
          color: Colors.blue,
          change: '+3',
        ),
        _buildStatCard(
          title: 'الإيجار الشهري',
          value: '45,000',
          icon: Icons.attach_money,
          color: Colors.orange,
          unit: 'ر.س',
        ),
        _buildStatCard(
          title: 'نسبة الإشغال',
          value: '85',
          icon: Icons.pie_chart,
          color: Colors.purple,
          unit: '%',
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
    String? change,
    String? unit,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                if (change != null)
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      change,
                      style: TextStyle(
                        color: Colors.green,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                if (unit != null)
                  Padding(
                    padding: EdgeInsets.only(left: 4),
                    child: Text(
                      unit,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // قسم التنبيهات
  Widget _buildAlertsSection() {
    final alerts = [
      {
        'title': 'دفعة متأخرة',
        'description': 'عقد #1024 - تأخر 5 أيام',
        'type': 'error',
        'time': 'منذ ساعتين',
      },
      {
        'title': 'عقد ينتهي قريباً',
        'description': 'عقد #1018 - ينتهي خلال 7 أيام',
        'type': 'warning',
        'time': 'منذ 5 ساعات',
      },
      {
        'title': 'دفعة جديدة',
        'description': 'عقد #1021 - تم دفع 5000 ر.س',
        'type': 'success',
        'time': 'منذ يوم',
      },
      {
        'title': 'صيانة مطلوبة',
        'description': 'وحدة #205 - يحتاج إصلاح',
        'type': 'info',
        'time': 'منذ يومين',
      },
    ];

    return Column(
      children: alerts.map((alert) {
        Color color;
        IconData icon;

        switch (alert['type']) {
          case 'error':
            color = Colors.red;
            icon = Icons.error_outline;
            break;
          case 'warning':
            color = Colors.orange;
            icon = Icons.warning_amber;
            break;
          case 'success':
            color = Colors.green;
            icon = Icons.check_circle_outline;
            break;
          default:
            color = Colors.blue;
            icon = Icons.info_outline;
        }

        return Card(
          margin: EdgeInsets.only(bottom: 10),
          elevation: 1,
          child: ListTile(
            leading: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            title: Text(alert['title']!),
            subtitle: Text(alert['description']!),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  alert['time']!,
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
            onTap: () {},
          ),
        );
      }).toList(),
    );
  }

  // العقود القريبة من الانتهاء
  Widget _buildExpiringContracts() {
    final contracts = [
      {'unit': 'الشقة 301', 'tenant': 'محمد أحمد', 'days': 3},
      {'unit': 'المكتب 105', 'tenant': 'شركة التقنية', 'days': 7},
      {'unit': 'الشقة 205', 'tenant': 'سعيد علي', 'days': 10},
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.orange.shade100),
      ),
      child: Column(
        children: contracts.map((contract) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.orange.shade100,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.contrast, color: Colors.orange, size: 20),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        // contract['unit']??,
                        'unit',
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                      Text(
                        // contract['tenant']!,
                        'tenant',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade100,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${contract['days']} أيام',
                    style: TextStyle(
                      color: Colors.orange.shade800,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  // المدفوعات المتأخرة
  Widget _buildOverduePayments() {
    final payments = [
      {'tenant': 'علي محمد', 'amount': '5,000', 'days': 5},
      {'tenant': 'سالم عبدالله', 'amount': '3,500', 'days': 12},
      {'tenant': 'نورة الكندري', 'amount': '4,200', 'days': 8},
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.red.shade100),
      ),
      child: Column(
        children: payments.map((payment) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.red.shade100,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.payment, color: Colors.red, size: 20),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        // payment['tenant']!,
                        'tenant',
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                      Text(
                        '${payment['amount']} ر.س',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.red.shade700,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.red.shade100,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${payment['days']} يوم',
                    style: TextStyle(
                      color: Colors.red.shade800,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
