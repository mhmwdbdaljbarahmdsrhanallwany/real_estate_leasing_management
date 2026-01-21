import 'package:flutter/material.dart';

// شاشة اشتراكات المؤسسة
// الوظيفة: إدارة الاشتراكات الشهرية للمؤسسة
// تعرض: تاريخ الاشتراكات، المدفوعات، الفواتير

class AgencySubscriptions extends StatefulWidget {
  const AgencySubscriptions({Key? key}) : super(key: key);

  @override
  State<AgencySubscriptions> createState() => _AgencySubscriptionsState();
}

class _AgencySubscriptionsState extends State<AgencySubscriptions> {
  // قائمة الاشتراكات (بيانات وهمية)
  final List<Map<String, dynamic>> subscriptions = [
    {
      'month': 'يناير 2024',
      'amount': 5000,
      'paid': 5000,
      'status': 'مدفوع',
      'paymentDate': '2024-01-05',
      'invoiceNumber': 'INV-2024-001',
    },
    {
      'month': 'ديسمبر 2023',
      'amount': 5000,
      'paid': 5000,
      'status': 'مدفوع',
      'paymentDate': '2023-12-03',
      'invoiceNumber': 'INV-2023-012',
    },
    {
      'month': 'نوفمبر 2023',
      'amount': 5000,
      'paid': 5000,
      'status': 'مدفوع',
      'paymentDate': '2023-11-02',
      'invoiceNumber': 'INV-2023-011',
    },
    {
      'month': 'أكتوبر 2023',
      'amount': 5000,
      'paid': 5000,
      'status': 'مدفوع',
      'paymentDate': '2023-10-04',
      'invoiceNumber': 'INV-2023-010',
    },
    {
      'month': 'سبتمبر 2023',
      'amount': 5000,
      'paid': 5000,
      'status': 'مدفوع',
      'paymentDate': '2023-09-06',
      'invoiceNumber': 'INV-2023-009',
    },
    {
      'month': 'أغسطس 2023',
      'amount': 5000,
      'paid': 4500,
      'status': 'مدفوع جزئياً',
      'paymentDate': '2023-08-15',
      'invoiceNumber': 'INV-2023-008',
    },
  ];

  // إحصائيات الاشتراكات
  final Map<String, dynamic> subscriptionStats = {
    'totalAmount': 30000,
    'totalPaid': 29500,
    'totalPending': 500,
    'onTimePayments': 5,
    'latePayments': 1,
    'averagePaymentDays': 5.2,
  };

  // متغير للتصفية
  String _filter = 'all'; // all, paid, pending, late

  @override
  Widget build(BuildContext context) {
    // تصفية الاشتراكات
    final filteredSubscriptions = subscriptions.where((subscription) {
      if (_filter == 'all') return true;
      if (_filter == 'paid') return subscription['status'] == 'مدفوع';
      if (_filter == 'pending') return subscription['status'] == 'قيد الانتظار';
      if (_filter == 'late') return subscription['status'] == 'متأخر';
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('اشتراكات المؤسسة'),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: _addSubscription,
            tooltip: 'إضافة اشتراك جديد',
          ),
        ],
      ),
      body: Column(
        children: [
          // إحصائيات سريعة
          _buildStatsCard(),

          // شريط التصفية
          _buildFilterBar(),

          // قائمة الاشتراكات
          Expanded(
            child: filteredSubscriptions.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.receipt_long,
                          size: 80,
                          color: Colors.grey.shade300,
                        ),
                        SizedBox(height: 16),
                        Text(
                          'لا توجد اشتراكات',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: EdgeInsets.all(16),
                    itemCount: filteredSubscriptions.length,
                    itemBuilder: (context, index) {
                      return _buildSubscriptionCard(
                        filteredSubscriptions[index],
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _paySubscription,
        icon: Icon(Icons.payment),
        label: Text('دفع اشتراك'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  // بطاقة الإحصائيات
  Widget _buildStatsCard() {
    return Card(
      margin: EdgeInsets.all(16),
      elevation: 3,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: _buildStatItem(
                    title: 'إجمالي المطلوب',
                    value: '${subscriptionStats['totalAmount']} ر.س',
                    color: Colors.blue,
                  ),
                ),
                Expanded(
                  child: _buildStatItem(
                    title: 'المدفوع',
                    value: '${subscriptionStats['totalPaid']} ر.س',
                    color: Colors.green,
                  ),
                ),
                Expanded(
                  child: _buildStatItem(
                    title: 'المتبقي',
                    value: '${subscriptionStats['totalPending']} ر.س',
                    color: Colors.orange,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildStatItem(
                    title: 'دفعات في الوقت',
                    value: subscriptionStats['onTimePayments'].toString(),
                    color: Colors.green,
                  ),
                ),
                Expanded(
                  child: _buildStatItem(
                    title: 'دفعات متأخرة',
                    value: subscriptionStats['latePayments'].toString(),
                    color: Colors.red,
                  ),
                ),
                Expanded(
                  child: _buildStatItem(
                    title: 'متوسط أيام الدفع',
                    value: '${subscriptionStats['averagePaymentDays']} يوم',
                    color: Colors.purple,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem({
    required String title,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        SizedBox(height: 4),
        Text(
          title,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
      ],
    );
  }

  // شريط التصفية
  Widget _buildFilterBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _buildFilterChip('الكل', 'all'),
            SizedBox(width: 8),
            _buildFilterChip('مدفوع', 'paid'),
            SizedBox(width: 8),
            _buildFilterChip('قيد الانتظار', 'pending'),
            SizedBox(width: 8),
            _buildFilterChip('متأخر', 'late'),
            SizedBox(width: 8),
            _buildFilterChip('هذا العام', 'this_year'),
            SizedBox(width: 8),
            _buildFilterChip('العام الماضي', 'last_year'),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, String value) {
    return FilterChip(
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

  // بطاقة اشتراك
  Widget _buildSubscriptionCard(Map<String, dynamic> subscription) {
    Color statusColor;
    IconData statusIcon;

    switch (subscription['status']) {
      case 'مدفوع':
        statusColor = Colors.green;
        statusIcon = Icons.check_circle;
        break;
      case 'مدفوع جزئياً':
        statusColor = Colors.orange;
        statusIcon = Icons.pending;
        break;
      case 'متأخر':
        statusColor = Colors.red;
        statusIcon = Icons.error;
        break;
      default:
        statusColor = Colors.grey;
        statusIcon = Icons.pending;
    }

    double paymentPercentage = subscription['paid'] / subscription['amount'];

    return Card(
      margin: EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  subscription['month'],
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Icon(statusIcon, size: 14, color: statusColor),
                      SizedBox(width: 4),
                      Text(
                        subscription['status'],
                        style: TextStyle(
                          color: statusColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            LinearProgressIndicator(
              value: paymentPercentage,
              backgroundColor: Colors.grey.shade200,
              color: statusColor,
              minHeight: 6,
            ),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'مدفوع: ${subscription['paid']} ر.س',
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  'المتبقي: ${subscription['amount'] - subscription['paid']} ر.س',
                  style: TextStyle(
                    color: Colors.orange,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            Divider(),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'رقم الفاتورة',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    Text(
                      subscription['invoiceNumber'],
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'تاريخ الدفع',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    Text(
                      subscription['paymentDate'],
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'المبلغ الإجمالي',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    Text(
                      '${subscription['amount']} ر.س',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () =>
                        _viewInvoice(subscription['invoiceNumber']),
                    icon: Icon(Icons.receipt, size: 16),
                    label: Text('عرض الفاتورة'),
                  ),
                ),
                SizedBox(width: 8),
                if (subscription['status'] != 'مدفوع')
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _paySubscriptionItem(subscription),
                      icon: Icon(Icons.payment, size: 16),
                      label: Text('دفع الآن'),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // دوال التنفيذ
  void _addSubscription() {
    // TODO: تنفيذ شاشة إضافة اشتراك جديد
    print('فتح شاشة إضافة اشتراك جديد');
  }

  void _paySubscription() {
    // TODO: تنفيذ شاشة دفع الاشتراك الحالي
    print('فتح شاشة دفع الاشتراك');
  }

  void _viewInvoice(String invoiceNumber) {
    // TODO: تنفيذ عرض الفاتورة
    print('عرض الفاتورة $invoiceNumber');
  }

  void _paySubscriptionItem(Map<String, dynamic> subscription) {
    // TODO: تنفيذ دفع اشتراك محدد
    print('دفع اشتراك ${subscription['month']}');
  }
}
