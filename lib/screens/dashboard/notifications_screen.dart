import 'package:flutter/material.dart';

// شاشة الإشعارات
// الوظيفة: عرض جميع الإشعارات والتنبيهات
// تحتوي على: تصفية الإشعارات، علامة المقروء/غير المقروء

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({Key? key}) : super(key: key);

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  // متغير للتصفية
  String _filter = 'all'; // all, unread, read

  // قائمة الإشعارات (بيانات وهمية)
  final List<Map<String, dynamic>> _notifications = [
    {
      'id': 1,
      'title': 'دفعة جديدة',
      'message': 'تم استلام دفعة بقيمة 5000 ر.س من المستأجر محمد أحمد',
      'type': 'payment',
      'time': 'قبل 5 دقائق',
      'read': false,
      'icon': Icons.payments,
      'color': Colors.green,
    },
    {
      'id': 2,
      'title': 'عقد جديد',
      'message': 'تم إنشاء عقد جديد للوحدة 305 مع المستأجر سعيد علي',
      'type': 'contract',
      'time': 'قبل ساعة',
      'read': false,
      'icon': Icons.contrast,
      'color': Colors.blue,
    },
    {
      'id': 3,
      'title': 'تأخير في الدفع',
      'message': 'المستأجر نورة الكندري متأخر في الدفعة لمدة 5 أيام',
      'type': 'alert',
      'time': 'قبل 3 ساعات',
      'read': true,
      'icon': Icons.warning,
      'color': Colors.orange,
    },
    {
      'id': 4,
      'title': 'طلب صيانة',
      'message': 'تم استلام طلب صيانة للوحدة 205',
      'type': 'maintenance',
      'time': 'قبل 5 ساعات',
      'read': true,
      'icon': Icons.build,
      'color': Colors.purple,
    },
    {
      'id': 5,
      'title': 'تحديث النظام',
      'message': 'تم تحديث النظام إلى الإصدار 2.1.0',
      'type': 'system',
      'time': 'قبل يوم',
      'read': true,
      'icon': Icons.system_update,
      'color': Colors.grey,
    },
    {
      'id': 6,
      'title': 'دفعة متأخرة',
      'message': 'دفعة العقد #1018 متأخرة لمدة 7 أيام',
      'type': 'alert',
      'time': 'قبل يومين',
      'read': true,
      'icon': Icons.error,
      'color': Colors.red,
    },
    {
      'id': 7,
      'title': 'تأكيد الدفع',
      'message': 'تم تأكيد دفعة بقيمة 4500 ر.س بواسطة التحويل البنكي',
      'type': 'payment',
      'time': 'قبل 3 أيام',
      'read': true,
      'icon': Icons.check_circle,
      'color': Colors.green,
    },
    {
      'id': 8,
      'title': 'تنبيه تجديد عقد',
      'message': 'عقد الوحدة 301 ينتهي خلال 15 يوم',
      'type': 'reminder',
      'time': 'قبل أسبوع',
      'read': true,
      'icon': Icons.notifications_active,
      'color': Colors.amber,
    },
  ];

  @override
  Widget build(BuildContext context) {
    // تصفية الإشعارات حسب الإعداد
    final filteredNotifications = _notifications.where((notification) {
      if (_filter == 'all') return true;
      if (_filter == 'unread') return !notification['read'];
      if (_filter == 'read') return notification['read'];
      return true;
    }).toList();

    return Scaffold(
      body: Column(
        children: [
          // شريط التصفية
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: Colors.grey.shade50,
            child: Row(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildFilterChip('الكل', 'all'),
                        SizedBox(width: 8),
                        _buildFilterChip('غير المقروء', 'unread'),
                        SizedBox(width: 8),
                        _buildFilterChip('المقروء', 'read'),
                        SizedBox(width: 8),
                        _buildFilterChip('المدفوعات', 'payment'),
                        SizedBox(width: 8),
                        _buildFilterChip('التنبيهات', 'alert'),
                        SizedBox(width: 8),
                        _buildFilterChip('العقود', 'contract'),
                      ],
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.more_vert),
                  onPressed: _showMoreOptions,
                ),
              ],
            ),
          ),

          // عدد الإشعارات
          Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'الإشعارات',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text(
                  '${_notifications.where((n) => !n['read']).length} غير مقروء',
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          // قائمة الإشعارات
          Expanded(
            child: filteredNotifications.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.notifications_none,
                          size: 80,
                          color: Colors.grey.shade300,
                        ),
                        SizedBox(height: 16),
                        Text(
                          'لا توجد إشعارات',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'ستظهر الإشعارات الجديدة هنا',
                          style: TextStyle(color: Colors.grey.shade500),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: EdgeInsets.only(bottom: 80),
                    itemCount: filteredNotifications.length,
                    itemBuilder: (context, index) {
                      final notification = filteredNotifications[index];
                      return _buildNotificationItem(notification);
                    },
                  ),
          ),
        ],
      ),

      // زر وضع القراءة للجميع
      floatingActionButton: _notifications.any((n) => !n['read'])
          ? FloatingActionButton.extended(
              onPressed: _markAllAsRead,
              icon: Icon(Icons.check_box_outlined),
              label: Text('وضع مقروء للكل'),
              backgroundColor: Colors.blue,
            )
          : null,
    );
  }

  // زر التصفية
  Widget _buildFilterChip(String label, String value) {
    return ChoiceChip(
      label: Text(label),
      selected: _filter == value,
      onSelected: (selected) {
        setState(() {
          _filter = value;
        });
      },
      selectedColor: Colors.blue,
      labelStyle: TextStyle(
        color: _filter == value ? Colors.white : Colors.black,
      ),
    );
  }

  // عنصر إشعار
  Widget _buildNotificationItem(Map<String, dynamic> notification) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      elevation: notification['read'] ? 0 : 2,
      color: notification['read'] ? Colors.white : Colors.blue.shade50,
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: notification['color'].withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            notification['icon'],
            color: notification['color'],
            size: 24,
          ),
        ),
        title: Text(
          notification['title'],
          style: TextStyle(
            fontWeight: notification['read']
                ? FontWeight.normal
                : FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(notification['message']),
            SizedBox(height: 4),
            Text(
              notification['time'],
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        trailing: notification['read']
            ? null
            : Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                ),
              ),
        onTap: () {
          _markAsRead(notification['id']);
        },
        onLongPress: () {
          _showNotificationActions(notification['id']);
        },
      ),
    );
  }

  // وضع علامة مقروء
  void _markAsRead(int id) {
    setState(() {
      final index = _notifications.indexWhere((n) => n['id'] == id);
      if (index != -1) {
        _notifications[index]['read'] = true;
      }
    });
  }

  // وضع علامة مقروء للجميع
  void _markAllAsRead() {
    setState(() {
      for (var notification in _notifications) {
        notification['read'] = true;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('تم وضع علامة مقروء لجميع الإشعارات'),
        backgroundColor: Colors.green,
      ),
    );
  }

  // خيارات إضافية
  void _showMoreOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.delete_outline, color: Colors.red),
                title: Text('حذف جميع الإشعارات المقروءة'),
                onTap: () {
                  Navigator.pop(context);
                  _deleteReadNotifications();
                },
              ),
              ListTile(
                leading: Icon(Icons.settings, color: Colors.blue),
                title: Text('إعدادات الإشعارات'),
                onTap: () {
                  Navigator.pop(context);
                  _openNotificationSettings();
                },
              ),
              ListTile(
                leading: Icon(Icons.refresh, color: Colors.green),
                title: Text('تحديث'),
                onTap: () {
                  Navigator.pop(context);
                  _refreshNotifications();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // حذف الإشعارات المقروءة
  void _deleteReadNotifications() {
    setState(() {
      _notifications.removeWhere((n) => n['read']);
    });
  }

  // فتح إعدادات الإشعارات
  void _openNotificationSettings() {
    // TODO: تنفيذ شاشة إعدادات الإشعارات
    print('فتح إعدادات الإشعارات');
  }

  // تحديث الإشعارات
  void _refreshNotifications() {
    // TODO: تنفيذ تحديث الإشعارات من الخادم
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('جاري تحديث الإشعارات...')));
  }

  // إجراءات على إشعار
  void _showNotificationActions(int id) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.check, color: Colors.green),
                title: Text('وضع علامة مقروء'),
                onTap: () {
                  Navigator.pop(context);
                  _markAsRead(id);
                },
              ),
              ListTile(
                leading: Icon(Icons.delete, color: Colors.red),
                title: Text('حذف'),
                onTap: () {
                  Navigator.pop(context);
                  _deleteNotification(id);
                },
              ),
              ListTile(
                leading: Icon(Icons.archive, color: Colors.orange),
                title: Text('أرشفة'),
                onTap: () {
                  Navigator.pop(context);
                  _archiveNotification(id);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _deleteNotification(int id) {
    setState(() {
      _notifications.removeWhere((n) => n['id'] == id);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('تم حذف الإشعار'), backgroundColor: Colors.red),
    );
  }

  void _archiveNotification(int id) {
    // TODO: تنفيذ الأرشفة
    print('أرشفة الإشعار $id');
  }
}
