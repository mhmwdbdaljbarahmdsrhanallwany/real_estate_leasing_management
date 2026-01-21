import 'package:flutter/material.dart';

// شاشة تفاصيل المالك
// الوظيفة: عرض معلومات مفصلة عن المالك وعقاراته
// ترتبط مع: owners_list.dart, add_owner.dart, agents_list.dart

class OwnerDetails extends StatefulWidget {
  final int ownerId;

  const OwnerDetails({Key? key, required this.ownerId}) : super(key: key);

  @override
  State<OwnerDetails> createState() => _OwnerDetailsState();
}

class _OwnerDetailsState extends State<OwnerDetails>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // بيانات المالك (بيانات وهمية)
  Map<String, dynamic> owner = {
    'id': 1,
    'name': 'محمد أحمد العلي',
    'phone': '+966501234567',
    'email': 'mohamed@example.com',
    'address': 'الرياض - حي الصحافة',
    'idNumber': '1012345678',
    'nationality': 'سعودي',
    'status': 'active',
    'joinDate': '2023-01-15',
    'notes': 'مالك معروف بالمصداقية والتعاون',
  };

  // عقارات المالك (بيانات وهمية)
  final List<Map<String, dynamic>> properties = [
    {
      'id': 1,
      'name': 'عمارة السلام',
      'address': 'الرياض - حي العليا',
      'type': 'سكني',
      'floors': 5,
      'units': 20,
      'occupied': 18,
      'totalRent': 60000,
    },
    {
      'id': 2,
      'name': 'برج النخيل',
      'address': 'الرياض - حي النخيل',
      'type': 'تجاري',
      'floors': 10,
      'units': 40,
      'occupied': 35,
      'totalRent': 120000,
    },
    {
      'id': 3,
      'name': 'فيلا الربيع',
      'address': 'الرياض - حي الربيع',
      'type': 'فيلا',
      'floors': 2,
      'units': 1,
      'occupied': 1,
      'totalRent': 15000,
    },
  ];

  // إحصائيات المالك
  Map<String, dynamic> stats = {
    'totalProperties': 3,
    'totalUnits': 61,
    'occupiedUnits': 54,
    'vacantUnits': 7,
    'occupancyRate': 88.5,
    'totalMonthlyRent': 195000,
    'totalContracts': 18,
    'activeContracts': 15,
    'expiringContracts': 3,
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    // TODO: جلب بيانات المالك من الخادم باستخدام widget.ownerId
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('تفاصيل المالك'),
        actions: [
          IconButton(
            icon: Icon(Icons.edit),
            onPressed: _editOwner,
            tooltip: 'تعديل المالك',
          ),
          IconButton(
            icon: Icon(Icons.share),
            onPressed: _shareOwner,
            tooltip: 'مشاركة',
          ),
          PopupMenuButton(
            itemBuilder: (context) {
              return [
                PopupMenuItem(
                  child: ListTile(
                    leading: Icon(Icons.people, color: Colors.blue),
                    title: Text('الوكلاء'),
                  ),
                  onTap: _viewAgents,
                ),
                PopupMenuItem(
                  child: ListTile(
                    leading: Icon(Icons.phone, color: Colors.green),
                    title: Text('الاتصال'),
                  ),
                  onTap: () => _callOwner(owner['phone']),
                ),
                PopupMenuItem(
                  child: ListTile(
                    leading: Icon(Icons.email, color: Colors.orange),
                    title: Text('إرسال بريد'),
                  ),
                  onTap: () => _emailOwner(owner['email']),
                ),
                PopupMenuItem(
                  child: ListTile(
                    leading: Icon(Icons.delete, color: Colors.red),
                    title: Text('حذف', style: TextStyle(color: Colors.red)),
                  ),
                  onTap: _deleteOwner,
                ),
              ];
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: 'المعلومات'),
            Tab(text: 'العقارات'),
            Tab(text: 'الإحصائيات'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // تبويب المعلومات
          _buildInfoTab(),

          // تبويب العقارات
          _buildPropertiesTab(),

          // تبويب الإحصائيات
          _buildStatsTab(),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addProperty,
        icon: Icon(Icons.add),
        label: Text('إضافة عقار'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  // تبويب المعلومات
  Widget _buildInfoTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // بطاقة المالك
          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.blue.shade100,
                            width: 3,
                          ),
                        ),
                        child: Icon(Icons.person, size: 40, color: Colors.blue),
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              owner['name'],
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue.shade900,
                              ),
                            ),
                            SizedBox(height: 8),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: owner['status'] == 'active'
                                    ? Colors.green.shade50
                                    : Colors.red.shade50,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                owner['status'] == 'active' ? 'نشط' : 'غير نشط',
                                style: TextStyle(
                                  color: owner['status'] == 'active'
                                      ? Colors.green
                                      : Colors.red,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Divider(),
                  SizedBox(height: 16),
                  _buildInfoRow('رقم الهاتف', owner['phone'], Icons.phone),
                  _buildInfoRow(
                    'البريد الإلكتروني',
                    owner['email'],
                    Icons.email,
                  ),
                  _buildInfoRow('رقم الهوية', owner['idNumber'], Icons.badge),
                  _buildInfoRow('الجنسية', owner['nationality'], Icons.flag),
                  _buildInfoRow('العنوان', owner['address'], Icons.location_on),
                  _buildInfoRow(
                    'تاريخ التسجيل',
                    owner['joinDate'],
                    Icons.calendar_today,
                  ),
                  if (owner['notes'].isNotEmpty)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 16),
                        Divider(),
                        SizedBox(height: 16),
                        Text(
                          'ملاحظات',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          owner['notes'],
                          style: TextStyle(color: Colors.grey.shade700),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),

          SizedBox(height: 24),

          // إجراءات سريعة
          Text(
            'إجراءات سريعة',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _buildActionButton(
                icon: Icons.phone,
                label: 'اتصال',
                color: Colors.green,
                onTap: () => _callOwner(owner['phone']),
              ),
              _buildActionButton(
                icon: Icons.email,
                label: 'بريد',
                color: Colors.orange,
                onTap: () => _emailOwner(owner['email']),
              ),
              _buildActionButton(
                icon: Icons.people,
                label: 'الوكلاء',
                color: Colors.blue,
                onTap: _viewAgents,
              ),
              _buildActionButton(
                icon: Icons.payments,
                label: 'دفعات',
                color: Colors.purple,
                onTap: _viewPayments,
              ),
              _buildActionButton(
                icon: Icons.contrast,
                label: 'عقود',
                color: Colors.teal,
                onTap: _viewContracts,
              ),
              _buildActionButton(
                icon: Icons.share,
                label: 'مشاركة',
                color: Colors.indigo,
                onTap: _shareOwner,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, IconData icon) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Colors.grey.shade600),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
                SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 30),
            SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(color: color, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }

  // تبويب العقارات
  Widget _buildPropertiesTab() {
    return Column(
      children: [
        // ملخص العقارات
        Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildPropertyStat(
                'العقارات',
                stats['totalProperties'].toString(),
                Icons.apartment,
              ),
              _buildPropertyStat(
                'الوحدات',
                stats['totalUnits'].toString(),
                Icons.home_work,
              ),
              _buildPropertyStat(
                'الإشغال',
                '${stats['occupancyRate']}%',
                Icons.pie_chart,
              ),
              _buildPropertyStat(
                'الإيجار',
                '${(stats['totalMonthlyRent'] / 1000).toStringAsFixed(0)}K',
                Icons.attach_money,
              ),
            ],
          ),
        ),

        // قائمة العقارات
        Expanded(
          child: properties.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.apartment,
                        size: 80,
                        color: Colors.grey.shade300,
                      ),
                      SizedBox(height: 16),
                      Text(
                        'لا توجد عقارات',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      SizedBox(height: 8),
                      ElevatedButton.icon(
                        onPressed: _addProperty,
                        icon: Icon(Icons.add),
                        label: Text('إضافة أول عقار'),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: EdgeInsets.all(16),
                  itemCount: properties.length,
                  itemBuilder: (context, index) {
                    return _buildPropertyCard(properties[index]);
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildPropertyStat(String label, String value, IconData icon) {
    return Column(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.blue.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.blue, size: 20),
        ),
        SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
      ],
    );
  }

  Widget _buildPropertyCard(Map<String, dynamic> property) {
    double occupancyRate = (property['occupied'] / property['units']) * 100;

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
                  property['name'],
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getPropertyTypeColor(
                      property['type'],
                    ).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    property['type'],
                    style: TextStyle(
                      color: _getPropertyTypeColor(property['type']),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            Text(
              property['address'],
              style: TextStyle(color: Colors.grey.shade600),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                _buildPropertyDetail(
                  'الطوابق',
                  property['floors'].toString(),
                  Icons.stairs,
                ),
                SizedBox(width: 20),
                _buildPropertyDetail(
                  'الوحدات',
                  property['units'].toString(),
                  Icons.home_work,
                ),
                SizedBox(width: 20),
                _buildPropertyDetail(
                  'المشغولة',
                  property['occupied'].toString(),
                  Icons.people,
                ),
              ],
            ),
            SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'نسبة الإشغال',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      SizedBox(height: 4),
                      LinearProgressIndicator(
                        value: occupancyRate / 100,
                        backgroundColor: Colors.grey.shade200,
                        color: _getOccupancyColor(occupancyRate),
                        minHeight: 8,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '${occupancyRate.toStringAsFixed(1)}%',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: _getOccupancyColor(occupancyRate),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'الإيجار الشهري',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '${property['totalRent']} ر.س',
                      style: TextStyle(
                        fontSize: 18,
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
                  child: OutlinedButton(
                    onPressed: () => _viewPropertyDetails(property['id']),
                    child: Text('عرض التفاصيل'),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _editProperty(property),
                    child: Text('تعديل'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPropertyDetail(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, size: 20, color: Colors.grey.shade600),
        SizedBox(height: 4),
        Text(value, style: TextStyle(fontWeight: FontWeight.bold)),
        SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
        ),
      ],
    );
  }

  Color _getPropertyTypeColor(String type) {
    switch (type) {
      case 'سكني':
        return Colors.blue;
      case 'تجاري':
        return Colors.green;
      case 'فيلا':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  Color _getOccupancyColor(double rate) {
    if (rate >= 90) return Colors.green;
    if (rate >= 70) return Colors.blue;
    if (rate >= 50) return Colors.orange;
    return Colors.red;
  }

  // تبويب الإحصائيات
  Widget _buildStatsTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // نظرة عامة
          Text(
            'نظرة عامة',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          GridView.count(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.4,
            children: [
              _buildStatCard(
                title: 'إجمالي الإيجار',
                value: '${stats['totalMonthlyRent']}',
                unit: 'ر.س',
                icon: Icons.attach_money,
                color: Colors.green,
              ),
              _buildStatCard(
                title: 'نسبة الإشغال',
                value: '${stats['occupancyRate']}',
                unit: '%',
                icon: Icons.pie_chart,
                color: Colors.blue,
              ),
              _buildStatCard(
                title: 'العقود النشطة',
                value: '${stats['activeContracts']}',
                unit: 'عقد',
                icon: Icons.contrast,
                color: Colors.orange,
              ),
              _buildStatCard(
                title: 'العقود المنتهية',
                value: '${stats['expiringContracts']}',
                unit: 'عقد',
                icon: Icons.event_busy,
                color: Colors.red,
              ),
            ],
          ),

          SizedBox(height: 24),

          // التوزيع حسب نوع العقار
          Text(
            'التوزيع حسب نوع العقار',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildPropertyTypeDistribution(),
                  SizedBox(height: 16),
                  _buildPropertyTypeLegend(),
                ],
              ),
            ),
          ),

          SizedBox(height: 24),

          // التوزيع حسب الإشغال
          Text(
            'التوزيع حسب الإشغال',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _buildOccupancyStat(
                          'مشغولة',
                          stats['occupiedUnits'],
                          Colors.green,
                        ),
                      ),
                      Expanded(
                        child: _buildOccupancyStat(
                          'شاغرة',
                          stats['vacantUnits'],
                          Colors.orange,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  LinearProgressIndicator(
                    value: stats['occupiedUnits'] / stats['totalUnits'],
                    backgroundColor: Colors.orange.shade100,
                    color: Colors.green,
                    minHeight: 20,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 24),

          // رسوم بيانية (مثال)
          Text(
            'الاتجاهات الشهرية',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Container(
                    height: 200,
                    child: Center(
                      child: Text(
                        'رسوم بيانية ستظهر هنا',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required String unit,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  value,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(width: 4),
                Text(
                  unit,
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                ),
              ],
            ),
            SizedBox(height: 4),
            Text(title, style: TextStyle(color: Colors.grey.shade600)),
          ],
        ),
      ),
    );
  }

  Widget _buildPropertyTypeDistribution() {
    // توزيع وهمي
    final distribution = [
      {'type': 'سكني', 'count': 1, 'color': Colors.blue},
      {'type': 'تجاري', 'count': 1, 'color': Colors.green},
      {'type': 'فيلا', 'count': 1, 'color': Colors.orange},
    ];

    // final total = distribution.fold(0, (sum, item) => sum + item['count']);

    return Column(
      children: distribution.map((item) {
        // double percentage = (item['count'] / total) * 100;
        //
        return Column(
          children: [
            Row(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    // color: item['color'],
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 8),
                Expanded(child: Text('type')),
                Text('%'),
              ],
            ),
            SizedBox(height: 8),
            LinearProgressIndicator(
              value: 4 / 100,
              backgroundColor: Colors.grey.shade200,
              // color: item['color'],
              minHeight: 6,
            ),
            SizedBox(height: 12),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildPropertyTypeLegend() {
    return Wrap(
      spacing: 20,
      runSpacing: 10,
      children: [
        _buildLegendItem('سكني', Colors.blue),
        _buildLegendItem('تجاري', Colors.green),
        _buildLegendItem('فيلا', Colors.orange),
      ],
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        SizedBox(width: 6),
        Text(label),
      ],
    );
  }

  Widget _buildOccupancyStat(String label, int value, Color color) {
    return Column(
      children: [
        Text(
          value.toString(),
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        SizedBox(height: 4),
        Text(label, style: TextStyle(color: Colors.grey.shade600)),
      ],
    );
  }

  // دوال التنفيذ
  void _editOwner() {
    // TODO: تنفيذ شاشة تعديل المالك
    print('تعديل المالك ${owner['name']}');
  }

  void _shareOwner() {
    // TODO: تنفيذ مشاركة بيانات المالك
    print('مشاركة بيانات المالك');
  }

  void _viewAgents() {
    // TODO: تنفيذ شاشة وكلاء المالك
    print('فتح وكلاء المالك');
  }

  void _callOwner(String phone) {
    // TODO: تنفيذ الاتصال بالمالك
    print('الاتصال بـ $phone');
  }

  void _emailOwner(String email) {
    // TODO: تنفيذ إرسال بريد للمالك
    print('إرسال بريد إلى $email');
  }

  void _deleteOwner() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('حذف المالك'),
          content: Text(
            'هل أنت متأكد من رغبتك في حذف المالك ${owner['name']}؟',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _performDeleteOwner();
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text('حذف'),
            ),
          ],
        );
      },
    );
  }

  void _performDeleteOwner() {
    // TODO: تنفيذ حذف المالك من الخادم
    print('حذف المالك ${owner['name']}');
    Navigator.pop(context);
  }

  void _viewPayments() {
    // TODO: تنفيذ شاشة دفعات المالك
    print('فتح دفعات المالك');
  }

  void _viewContracts() {
    // TODO: تنفيذ شاشة عقود المالك
    print('فتح عقود المالك');
  }

  void _addProperty() {
    // TODO: تنفيذ شاشة إضافة عقار
    print('إضافة عقار جديد');
  }

  void _viewPropertyDetails(int propertyId) {
    // TODO: تنفيذ شاشة تفاصيل العقار
    print('فتح تفاصيل العقار $propertyId');
  }

  void _editProperty(Map<String, dynamic> property) {
    // TODO: تنفيذ شاشة تعديل العقار
    print('تعديل العقار ${property['name']}');
  }
}
