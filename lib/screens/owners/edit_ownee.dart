import 'package:flutter/material.dart';
import 'package:untitled1/api/link/links.dart';

import '../../api/functionsapi/funaction.dart';
import '../../api/models/owner_model.dart';

// شاشة إضافة مالك جديد
// الوظيفة: إضافة مالك جديد إلى النظام
// ترتبط مع: owners_list.dart

class EditOwner extends StatefulWidget {
  final Owner owner; // استلام بيانات المالك
  const EditOwner({Key? key, required this.owner}) : super(key: key);

  @override
  State<EditOwner> createState() => _AddOwnerState();
}

class _AddOwnerState extends State<EditOwner> {
  final _formKey = GlobalKey<FormState>();

  // متحكمات النص
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _idNumberController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _nationalityController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  // متغيرات أخرى
  String? _ownerType;
  String? _idType;
  String? _status;

  // قوائم الاختيار
  final List<Map<String, String>> ownerTypes = [
    {'value': 'individual', 'label': 'فرد'},
    {'value': 'company', 'label': 'شركة'},
    {'value': 'government', 'label': 'جهة حكومية'},
  ];

  final List<Map<String, String>> idTypes = [
    {'value': 'national_id', 'label': 'هوية وطنية'},
    {'value': 'iqama', 'label': 'إقامة'},
    {'value': 'passport', 'label': 'جواز سفر'},
    {'value': 'commercial_register', 'label': 'سجل تجاري'},
  ];

  final List<Map<String, String>> statusOptions = [
    {'value': 'active', 'label': 'نشط'},
    {'value': 'inactive', 'label': 'غير نشط'},
    {'value': 'pending', 'label': 'قيد المراجعة'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('إضافة مالك جديد'),
        actions: [
          IconButton(
            icon: Icon(Icons.save),
            onPressed: _saveOwner,
            tooltip: 'حفظ المالك',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // معلومات أساسية
              _buildSection(
                title: 'معلومات أساسية',
                icon: Icons.person,
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: 'الاسم الكامل *',
                      prefixIcon: Icon(Icons.person_outline),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'يرجى إدخال الاسم';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: _ownerType,
                    decoration: InputDecoration(
                      labelText: 'نوع المالك *',
                      prefixIcon: Icon(Icons.category),
                      border: OutlineInputBorder(),
                    ),
                    items: ownerTypes.map((type) {
                      return DropdownMenuItem(
                        value: type['value'],
                        child: Text(type['label']!),
                      );
                    }).toList(),
                    validator: (value) {
                      if (value == null) {
                        return 'يرجى اختيار نوع المالك';
                      }
                      return null;
                    },
                    onChanged: (value) {
                      setState(() {
                        _ownerType = value;
                      });
                    },
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      labelText: 'رقم الهاتف *',
                      prefixIcon: Icon(Icons.phone),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'يرجى إدخال رقم الهاتف';
                      }
                      if (value.length < 10) {
                        return 'رقم هاتف غير صالح';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: 'البريد الإلكتروني',
                      prefixIcon: Icon(Icons.email),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value != null &&
                          value.isNotEmpty &&
                          !value.contains('@')) {
                        return 'بريد إلكتروني غير صالح';
                      }
                      return null;
                    },
                  ),
                ],
              ),

              SizedBox(height: 24),

              // معلومات الهوية
              _buildSection(
                title: 'معلومات الهوية',
                icon: Icons.badge,
                children: [
                  DropdownButtonFormField<String>(
                    value: _idType,
                    decoration: InputDecoration(
                      labelText: 'نوع الوثيقة *',
                      prefixIcon: Icon(Icons.credit_card),
                      border: OutlineInputBorder(),
                    ),
                    items: idTypes.map((type) {
                      return DropdownMenuItem(
                        value: type['value'],
                        child: Text(type['label']!),
                      );
                    }).toList(),
                    validator: (value) {
                      if (value == null) {
                        return 'يرجى اختيار نوع الوثيقة';
                      }
                      return null;
                    },
                    onChanged: (value) {
                      setState(() {
                        _idType = value;
                      });
                    },
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: _idNumberController,
                    decoration: InputDecoration(
                      labelText: 'رقم الوثيقة *',
                      prefixIcon: Icon(Icons.numbers),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'يرجى إدخال رقم الوثيقة';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: _nationalityController,
                    decoration: InputDecoration(
                      labelText: 'الجنسية',
                      prefixIcon: Icon(Icons.flag),
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 24),

              // معلومات إضافية
              _buildSection(
                title: 'معلومات إضافية',
                icon: Icons.info,
                children: [
                  TextFormField(
                    controller: _addressController,
                    maxLines: 2,
                    decoration: InputDecoration(
                      labelText: 'العنوان',
                      prefixIcon: Icon(Icons.location_on),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: _status,
                    decoration: InputDecoration(
                      labelText: 'الحالة',
                      prefixIcon: Icon(Icons.circle),
                      border: OutlineInputBorder(),
                    ),
                    items: statusOptions.map((status) {
                      return DropdownMenuItem(
                        value: status['value'],
                        child: Text(status['label']!),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _status = value;
                      });
                    },
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: _notesController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: 'ملاحظات',
                      prefixIcon: Icon(Icons.note),
                      border: OutlineInputBorder(),
                      alignLabelWithHint: true,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 32),

              // أزرار الحفظ والإلغاء
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text('إلغاء'),
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _saveOwner,
                      child: Text('حفظ التعديلات'),
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 2,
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
                    borderRadius: BorderRadius.circular(8),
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

  ApiService apiService = ApiService();

  @override
  void initState() {
    super.initState();
  }

  Future<void> _saveOwner() async {
    if (!_formKey.currentState!.validate()) return;

    Owner newOwner = Owner(
      ownerId: 0,
      agencyId: null,
      fullName: _nameController.text.trim(),
      phone: _phoneController.text.trim().toString(),
      email: _emailController.text.trim(),
      address: _addressController.text.trim(),
      createdAt: DateTime.now(),
      ownerType: _ownerType!,
      idType: _idType!,
      idNumber: _idNumberController.text.trim().toString(),
      nationality: _nationalityController.text.trim(),
      status: _status ?? "active",
      notes: _notesController.text.trim(),
    );

    try {
      final response = await apiService.postRequest(
        ApiLinks.addOwnerAgent,
        newOwner.toJson(),
      );

      if (response['status'] == 'success') {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('✅ تم حفظ التعديلات  بنجاح')));

        Navigator.pop(context, true); // 🔥 رجوع مع تحديث القائمة
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response['message'] ?? 'فشل التعديل')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('❌ خطأ في الاتصال بالخادم')));
    }
  }
}
