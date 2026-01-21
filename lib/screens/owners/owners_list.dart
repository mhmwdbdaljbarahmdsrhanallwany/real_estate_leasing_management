import 'package:flutter/material.dart';

import '../../api/functionsapi/funaction.dart';
import '../../api/link/links.dart';
import '../../app/routes.dart';

// شاشة قائمة الملاك
// الوظيفة: عرض جميع ملاك العقارات وإدارتهم
// ترتبط مع: owner_details.dart, add_owner.dart, agents_list.dart

class OwnersList extends StatefulWidget {
  const OwnersList({Key? key}) : super(key: key);

  @override
  State<OwnersList> createState() => _OwnersListState();
}

class _OwnersListState extends State<OwnersList> {
  ApiService apiService = ApiService();

  // تعريف قائمة الملاك
  List<Map<String, dynamic>> owners = [];

  @override
  void initState() {
    super.initState();
    fetchOwner();
  }

  Future<void> fetchOwner() async {
    try {
      var response = await apiService.getRequest(ApiLinks.Getowners);

      if (response['status'] == "success" && response['data'] != null) {
        // جلب البيانات مباشرة
        List<dynamic> data = response['data'];

        // تحويل إلى قائمة Map<String, dynamic>
        owners = data.cast<Map<String, dynamic>>();

        print("تم تحميل ${owners.length} مالك");
        setState(() {}); // تحديث واجهة المستخدم بعد التحميل
      } else {
        print("لا توجد بيانات أو status ليس success");
      }
    } catch (e) {
      print(" حدث خطأ في تحميل البيانات: $e");
    }
  }

  Future<void> _deleteOwner(Map<String, dynamic> owner) async {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('حذف المالك'),
          content: Text(
            'هل أنت متأكد من رغبتك في حذف المالك ${owner['full_name']}؟',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.pop(context); // إغلاق الحوار أولًا

                // استخراج المعرف هنا بعد الضغط على الزر
                final ownerId = owner['owner_id'] ?? owner['id'];
                print("================= $ownerId ====================");

                try {
                  final response = await apiService.postRequest(
                    ApiLinks.Deleteowner,
                    {"owner_id": ownerId.toString()},
                  );

                  if (response['status'] == 'success') {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('تم حذف المالك بنجاح'),
                        backgroundColor: Colors.green,
                      ),
                    );
                    fetchOwner();
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(response['message'] ?? 'حدث خطأ'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('حدث خطأ: $e'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text('حذف'),
            ),
          ],
        );
      },
    );
  }

  // متغير للبحث
  String _searchQuery = '';

  // متغير للتصفية
  String _filterStatus = 'all'; // all, active, inactive

  // متغير للترتيب
  String _sortBy = 'name'; // name, properties, rent, date

  @override
  Widget build(BuildContext context) {
    // تصفية وترتيب الملاك
    final filteredOwners = owners.where((owner) {
      // التصفية حسب البحث
      if (_searchQuery.isNotEmpty) {
        final name = owner['name']?.toLowerCase() ?? '';
        final phone = owner['phone']?.toLowerCase() ?? '';
        final email = owner['email']?.toLowerCase() ?? '';
        final query = _searchQuery.toLowerCase();

        if (!name.contains(query) &&
            !phone.contains(query) &&
            !email.contains(query)) {
          return false;
        }
      }

      // التصفية حسب الحالة
      if (_filterStatus != 'all' && owner['status'] != _filterStatus) {
        return false;
      }

      return true;
    }).toList();

    // الترتيب
    filteredOwners.sort((a, b) {
      switch (_sortBy) {
        case 'name':
          return (a['name'] ?? '').compareTo(b['name'] ?? '');
        case 'properties':
          return (b['properties'] ?? 0).compareTo(a['properties'] ?? 0);
        case 'rent':
          return (b['totalRent'] ?? 0).compareTo(a['totalRent'] ?? 0);
        case 'date':
          return (b['joinDate'] ?? '').compareTo(a['joinDate'] ?? '');
        default:
          return (a['name'] ?? '').compareTo(b['name'] ?? '');
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text('الملاك'),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: _addOwner,
            tooltip: 'إضافة مالك جديد',
          ),
          IconButton(
            icon: Icon(Icons.filter_alt),
            onPressed: _showFilterDialog,
            tooltip: 'تصفية وترتيب',
          ),
        ],
      ),
      body: Column(
        children: [
          // شريط البحث
          Padding(
            padding: EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'بحث عن مالك...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                filled: true,
                fillColor: Colors.grey.shade50,
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),

          // ملخص سريع
          _buildSummaryStats(),

          // عدد النتائج
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${filteredOwners.length} مالك',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade600,
                  ),
                ),
                if (_filterStatus != 'all' || _sortBy != 'name')
                  TextButton(
                    onPressed: _clearFilters,
                    child: Text('إزالة الفلتر'),
                  ),
              ],
            ),
          ),

          // قائمة الملاك
          Expanded(
            child: filteredOwners.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.people_outline,
                          size: 80,
                          color: Colors.grey.shade300,
                        ),
                        SizedBox(height: 16),
                        Text(
                          'لا توجد نتائج',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          _searchQuery.isNotEmpty
                              ? 'جرب مصطلحات بحث أخرى'
                              : 'إضافة مالك جديد',
                          style: TextStyle(color: Colors.grey.shade500),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: EdgeInsets.only(bottom: 80),
                    itemCount: filteredOwners.length,
                    itemBuilder: (context, index) {
                      return _buildOwnerCard(filteredOwners[index]);
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addOwner,
        child: Icon(Icons.add),
        backgroundColor: Colors.blue,
      ),
    );
  }

  // ملخص سريع للإحصائيات
  Widget _buildSummaryStats() {
    final totalOwners = owners.length;
    final activeOwners = owners.where((o) => o['status'] == 'active').length;

    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem(
            value: totalOwners.toString(),
            label: 'إجمالي الملاك',
            icon: Icons.people,
          ),
          _buildStatItem(
            value: activeOwners.toString(),
            label: 'نشطين',
            icon: Icons.check_circle,
            color: Colors.green,
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required String value,
    required String label,
    required IconData icon,
    Color color = Colors.blue,
  }) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 24),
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

  // بطاقة المالك مع أيقونة الحذف
  Widget _buildOwnerCard(Map<String, dynamic> owner) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      elevation: 2,
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: owner['status'] == 'active'
                ? Colors.blue.shade50
                : Colors.grey.shade200,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.person,
            color: owner['status'] == 'active' ? Colors.blue : Colors.grey,
            size: 30,
          ),
        ),
        title: Text(
          owner['full_name'] ?? owner['name'] ?? '',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 4),
            Text(owner['phone'] ?? ''),
            SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.apartment, size: 14, color: Colors.grey),
                SizedBox(width: 4),
                Text('${owner['properties'] ?? 0} عقار'),
                SizedBox(width: 12),
                Icon(Icons.home_work, size: 14, color: Colors.grey),
                SizedBox(width: 4),
                Text('${owner['units'] ?? 0} وحدة'),
              ],
            ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${owner['totalRent'] ?? 0} ر.س',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                SizedBox(height: 4),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: owner['status'] == 'active'
                        ? Colors.green.shade50
                        : Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    owner['status'] == 'active' ? 'نشط' : 'غير نشط',
                    style: TextStyle(
                      fontSize: 10,
                      color: owner['status'] == 'active'
                          ? Colors.green
                          : Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(width: 8),
            IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () => _deleteOwner(owner['id']),
              tooltip: 'حذف المالك',
            ),
          ],
        ),
        onTap: () => _viewOwnerDetails(owner['id']),
        onLongPress: () => _showOwnerOptions(owner),
      ),
    );
  }

  // حوار التصفية والترتيب
  void _showFilterDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              padding: EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'تصفية وترتيب',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),

                  Text(
                    'حالة المالك',
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      _buildFilterChip('الكل', 'all', _filterStatus, (value) {
                        setState(() => _filterStatus = value);
                      }),
                      _buildFilterChip('نشط', 'active', _filterStatus, (value) {
                        setState(() => _filterStatus = value);
                      }),
                      _buildFilterChip('غير نشط', 'inactive', _filterStatus, (
                        value,
                      ) {
                        setState(() => _filterStatus = value);
                      }),
                    ],
                  ),

                  SizedBox(height: 20),

                  Text(
                    'ترتيب حسب',
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 8),
                  Column(
                    children: [
                      _buildSortOption('الاسم', 'name', _sortBy, (value) {
                        setState(() => _sortBy = value);
                      }),
                      _buildSortOption('عدد العقارات', 'properties', _sortBy, (
                        value,
                      ) {
                        setState(() => _sortBy = value);
                      }),
                      _buildSortOption('الإيجار الشهري', 'rent', _sortBy, (
                        value,
                      ) {
                        setState(() => _sortBy = value);
                      }),
                      _buildSortOption('تاريخ التسجيل', 'date', _sortBy, (
                        value,
                      ) {
                        setState(() => _sortBy = value);
                      }),
                    ],
                  ),

                  SizedBox(height: 30),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text('إلغاء'),
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {});
                            Navigator.pop(context);
                          },
                          child: Text('تطبيق'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildFilterChip(
    String label,
    String value,
    String currentValue,
    ValueChanged<String> onSelected,
  ) {
    return ChoiceChip(
      label: Text(label),
      selected: currentValue == value,
      onSelected: (_) => onSelected(value),
      selectedColor: Colors.blue,
      labelStyle: TextStyle(
        color: currentValue == value ? Colors.white : Colors.black,
      ),
    );
  }

  Widget _buildSortOption(
    String label,
    String value,
    String currentValue,
    ValueChanged<String> onSelected,
  ) {
    return RadioListTile<String>(
      title: Text(label),
      value: value,
      groupValue: currentValue,
      onChanged: (value) => onSelected(value!),
    );
  }

  // دوال التنفيذ
  void _addOwner() {
    Navigator.pushNamed(context, Routes.addOwner);
    print('فتح شاشة إضافة مالك جديد');
  }

  void _viewOwnerDetails(int ownerId) {
    print('فتح تفاصيل المالك $ownerId');
  }

  void _showOwnerOptions(Map<String, dynamic> owner) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.remove_red_eye, color: Colors.blue),
                title: Text('عرض التفاصيل'),
                onTap: () {
                  Navigator.pop(context);
                  _viewOwnerDetails(owner['id']);
                },
              ),
              Divider(),
              ListTile(
                leading: Icon(Icons.edit, color: Colors.orange),
                title: Text('تعديل'),
                onTap: () {
                  Navigator.pop(context);
                  _editOwner(owner);
                },
              ),
              Divider(),
              ListTile(
                leading: Icon(Icons.people, color: Colors.green),
                title: Text('الوكلاء'),
                onTap: () {
                  Navigator.pop(context);
                  _viewOwnerAgents(owner['id']);
                },
              ),
              Divider(),
              ListTile(
                leading: Icon(Icons.phone, color: Colors.purple),
                title: Text('الاتصال'),
                onTap: () {
                  Navigator.pop(context);
                  _callOwner(owner['phone']);
                },
              ),
              Divider(),
              ListTile(
                leading: Icon(Icons.email, color: Colors.teal),
                title: Text('إرسال بريد'),
                onTap: () {
                  Navigator.pop(context);
                  _emailOwner(owner['email']);
                },
              ),
              Divider(),
              ListTile(
                leading: Icon(Icons.delete, color: Colors.red),
                title: Text('حذف', style: TextStyle(color: Colors.red)),
                onTap: () {
                  Navigator.pop(context);

                  _deleteOwner(owner['owner_id']);
                  fetchOwner();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _clearFilters() {
    setState(() {
      _searchQuery = '';
      _filterStatus = 'all';
      _sortBy = 'name';
    });
  }

  void _editOwner(Map<String, dynamic> owner) {
    print('تعديل المالك ${owner['name']}');
  }

  void _viewOwnerAgents(int ownerId) {
    print('فتح وكلاء المالك $ownerId');
  }

  void _callOwner(String phone) {
    print('الاتصال بـ $phone');
  }

  void _emailOwner(String email) {
    print('إرسال بريد إلى $email');
  }

  void _performDeleteOwner(int ownerId) {
    setState(() {
      owners.removeWhere((owner) => owner['id'] == ownerId);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('تم حذف المالك'), backgroundColor: Colors.green),
    );
  }
}
