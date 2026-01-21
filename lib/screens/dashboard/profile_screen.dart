import 'package:flutter/material.dart';
import 'package:untitled1/api/link/links.dart';

import '../../api/functionsapi/funaction.dart';
import '../../main.dart';

// شاشة الملف الشخصي
// الوظيفة: عرض وتعديل معلومات المستخدم والمؤسسة
// تحتوي على: معلومات شخصية، إعدادات الحساب، معلومات المؤسسة

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

String username = sharedPref.getString('username') ?? 'اسم المستخدم';
String email = sharedPref.getString('emailr') ?? 'البريد الإلكتروني';
String phone = sharedPref.getString('phone') ?? 'رقم الهاتف';
String role = sharedPref.getString('role') ?? 'الدور';
String date = sharedPref.getString('created_at') ?? 'الدور';

class _ProfileScreenState extends State<ProfileScreen> {
  // معلومات المستخدم (بيانات وهمية)
  Map<String, dynamic> _userData = {
    'name': username,
    'email': email,
    'phone': phone,
    'role': 'مدير مؤسسة',
    'joinDate': date,
    'profileImage': null, // يمكن أن يكون URL صورة
  };

  // معلومات المؤسسة (بيانات وهمية)
  Map<String, dynamic> _agencyData = {
    'name': 'شركة الأمل العقارية   ',
    'commercialRegistration': '1012345678',
    'taxNumber': '300123456789123',
    'type': 'شركة',
    'address': 'الرياض - حي العليا',
    'phone': '+966112345678',
    'email': 'info@al-amal.com',
    'status': 'نشطة',
  };
  ApiService apiService = ApiService();

  Future<List<Map<String, dynamic>>> fetchAgencies() async {
    // نستخدم try-catch لمعالجة أي أخطاء أثناء الاتصال بالسيرفر
    try {
      // 1️⃣ إرسال طلب GET للسيرفر للحصول على بيانات المؤسسات
      final response = await apiService.getRequest(ApiLinks.Getagencies);

      // 2️⃣ طباعة الرد في وحدة التحكم لرؤية ما أرسله السيرفر
      print('Response from server: $response');

      // 3️⃣ التحقق إذا كان الرد ناجحاً
      if (response['success'] == true) {
        // إذا كان النجاح true، نحول البيانات إلى قائمة من الخرائط
        List agenciesJson = response['data'];

        // نعيد البيانات بشكل مناسب للبرنامج
        return List<Map<String, dynamic>>.from(agenciesJson);
      } else {
        // إذا كانت هناك مشكلة، نطبع رسالة الخطأ
        print('رسالة من السيرفر: ${response['message']}');

        // نعيد قائمة فارغة بدلًا من البيانات
        return [];
      }
    } catch (e) {
      // إذا حصل خطأ أثناء الاتصال بالسيرفر، نطبعه
      print('خطأ في الاتصال: $e');

      // نعيد قائمة فارغة بدلًا من البيانات
      return [];
    }
  }

  // الإعدادات
  bool _notificationsEnabled = true;
  bool _darkMode = false;
  bool _biometricLogin = false;

  @override
  Widget build(BuildContext context) {
    fetchAgencies();
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // رأس الملف الشخصي
            _buildProfileHeader(),

            // القائمة الرئيسية
            _buildMainList(),

            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // رأس الملف الشخصي
  Widget _buildProfileHeader() {
    return Container(
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          // الصورة الشخصية
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  border: Border.all(color: Colors.white, width: 4),
                ),
                child: _userData['profileImage'] == null
                    ? Icon(Icons.person, size: 60, color: Colors.blue)
                    : CircleAvatar(
                        backgroundImage: NetworkImage(
                          _userData['profileImage'],
                        ),
                        radius: 60,
                      ),
              ),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: Icon(Icons.camera_alt, size: 20, color: Colors.blue),
                  onPressed: _changeProfilePicture,
                ),
              ),
            ],
          ),

          SizedBox(height: 20),

          // الاسم والدور
          Text(
            _userData["name"],
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 8),

          Text(
            _userData['role'],
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 16,
            ),
          ),

          SizedBox(height: 16),

          // معلومات الاتصال
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildContactInfo(icon: Icons.email, text: _userData['email']),
              SizedBox(width: 20),
              _buildContactInfo(icon: Icons.phone, text: _userData['phone']),
            ],
          ),

          SizedBox(height: 20),

          // زر تعديل الملف الشخصي
          ElevatedButton(
            onPressed: _editProfile,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.blue,
              padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            child: Text('تعديل الملف الشخصي'),
          ),
        ],
      ),
    );
  }

  Widget _buildContactInfo({required IconData icon, required String text}) {
    return Row(
      children: [
        Icon(icon, color: Colors.white, size: 16),
        SizedBox(width: 6),
        Text(
          text,
          style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 12),
        ),
      ],
    );
  }

  // القائمة الرئيسية
  Widget _buildMainList() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: FutureBuilder<List<Map<String, dynamic>>>(
        future: fetchAgencies(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('خطأ في جلب البيانات'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('لا توجد مؤسسات'));
          } else {
            // لدينا بيانات
            final agencies = snapshot.data!;
            // استخدم أول مؤسسة كمثال
            final firstAgency = agencies[0];

            return Column(
              children: [
                // معلومات المؤسسة
                _buildSectionCard(
                  title: 'معلومات المؤسسة',
                  icon: Icons.business,
                  children: [
                    _buildInfoItem(
                      'اسم المؤسسة',
                      firstAgency['agency_name'] ?? '-',
                    ),
                    _buildInfoItem(
                      ' رقم هاتف الموسسة',
                      firstAgency['phone'] ?? '-',
                    ),
                    _buildInfoItem(
                      'السجل التجاري',
                      firstAgency['commercial_registration'] ?? '-',
                    ),
                    _buildInfoItem(
                      'الرقم الضريبي',
                      firstAgency['tax_number'] ?? '-',
                    ),
                    _buildInfoItem(
                      'نوع المؤسسة',
                      firstAgency['agency_type'] ?? '-',
                    ),
                    _buildInfoItem(
                      ' عنوان المؤسسة',
                      firstAgency['address'] ?? '-',
                    ),
                    _buildInfoItem(
                      'الحالة',
                      (firstAgency['status'] == 'active') ? 'نشط' : 'غير نشط',
                    ),
                    SizedBox(height: 10),
                    _buildInfoItem(
                      '  تاريخ انشاء المؤسسة',
                      firstAgency['created_at'] ?? '-',
                    ),

                    _buildInfoItem(
                      '  تاريخ تعديل المؤسسة',
                      firstAgency['updated_at'] ?? '-',
                    ),
                    ElevatedButton(
                      onPressed: _editAgencyInfo,
                      child: Text('تعديل معلومات المؤسسة'),
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(double.infinity, 40),
                      ),
                    ),
                  ],
                ),

                // باقي الأقسام مثل إعدادات الحساب، الأمان، ... كما هو
                // _buildSettingsAndOtherSections(),
              ],
            );
          }
        },
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: Colors.blue, size: 20),
                ),
                SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // دوال التنفيذ (ستتم إضافتها لاحقاً)

  void _changeProfilePicture() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.camera_alt),
                title: Text('التقاط صورة'),
                onTap: () {
                  Navigator.pop(context);
                  _takePhoto();
                },
              ),
              ListTile(
                leading: Icon(Icons.photo_library),
                title: Text('اختيار من المعرض'),
                onTap: () {
                  Navigator.pop(context);
                  _pickFromGallery();
                },
              ),
              ListTile(
                leading: Icon(Icons.delete, color: Colors.red),
                title: Text('حذف الصورة', style: TextStyle(color: Colors.red)),
                onTap: () {
                  Navigator.pop(context);
                  _deleteProfilePicture();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _editProfile() {
    // TODO: تنفيذ شاشة تعديل الملف الشخصي
    print('فتح شاشة تعديل الملف الشخصي');
  }

  void _editAgencyInfo() {
    // TODO: تنفيذ شاشة تعديل معلومات المؤسسة
    print('فتح شاشة تعديل معلومات المؤسسة');
  }

  void _changePassword() {
    // TODO: تنفيذ شاشة تغيير كلمة المرور
    print('فتح شاشة تغيير كلمة المرور');
  }

  void _viewConnectedDevices() {
    // TODO: تنفيذ شاشة الأجهزة المتصلة
    print('فتح شاشة الأجهزة المتصلة');
  }

  void _viewActivityLog() {
    // TODO: تنفيذ شاشة سجل النشاط
    print('فتح شاشة سجل النشاط');
  }

  void _openHelp() {
    // TODO: تنفيذ شاشة المساعدة
    print('فتح شاشة المساعدة');
  }

  void _aboutApp() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('عن التطبيق'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'إدارة تأجير العقارات',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(height: 10),
              Text('الإصدار: 1.0.0'),
              Text('الشركة: الأمل العقارية'),
              Text('البريد: support@al-amal.com'),
              SizedBox(height: 10),
              Text(
                'تطبيق متكامل لإدارة عمليات تأجير العقارات بكفاءة وسهولة.',
                style: TextStyle(color: Colors.grey.shade600),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('موافق'),
            ),
          ],
        );
      },
    );
  }

  void _rateApp() {
    // TODO: تنفيذ تقييم التطبيق
    print('فتح تقييم التطبيق');
  }

  void _shareApp() {
    // TODO: تنفيذ مشاركة التطبيق
    print('مشاركة التطبيق');
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('تسجيل الخروج'),
          content: Text('هل أنت متأكد من رغبتك في تسجيل الخروج؟'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _performLogout();
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text('تسجيل الخروج'),
            ),
          ],
        );
      },
    );
  }

  void _performLogout() {
    // TODO: تنفيذ تسجيل الخروج الفعلي
    print('تسجيل الخروج');
  }

  void _takePhoto() {
    // TODO: تنفيذ التقاط صورة
    print('التقاط صورة');
  }

  void _pickFromGallery() {
    // TODO: تنفيذ اختيار صورة من المعرض
    print('اختيار صورة من المعرض');
  }

  void _deleteProfilePicture() {
    setState(() {
      _userData['profileImage'] = null;
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('تم حذف الصورة الشخصية')));
  }
}
