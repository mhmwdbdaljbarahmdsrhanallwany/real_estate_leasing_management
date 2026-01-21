import 'package:flutter/material.dart';

// شاشة إضافة وكيل جديد للمالك
// الوظيفة: إضافة وكيل جديد للمالك
// ترتبط مع: agents_list.dart

class AddAgent extends StatefulWidget {
  final int ownerId;
  final String ownerName;

  const AddAgent({Key? key, required this.ownerId, required this.ownerName})
    : super(key: key);

  @override
  State<AddAgent> createState() => _AddAgentState();
}

class _AddAgentState extends State<AddAgent> {
  final _formKey = GlobalKey<FormState>();

  // متحكمات النص
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _idNumberController = TextEditingController();
  final TextEditingController _startDateController = TextEditingController();
  final TextEditingController _endDateController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  // متغيرات أخرى
  String? _role;
  String? _authorizationType;
  String? _idType;

  // قوائم الاختيار
  final List<Map<String, String>> roles = [
    {'value': 'administrative', 'label': 'وكيل إداري'},
    {'value': 'legal', 'label': 'وكيل قانوني'},
    {'value': 'financial', 'label': 'وكيل مالي'},
    {'value': 'general', 'label': 'وكيل عام'},
  ];

  final List<Map<String, String>> authorizationTypes = [
    {'value': 'full', 'label': 'تفويض كامل'},
    {'value': 'limited', 'label': 'تفويض محدود'},
    {'value': 'specific', 'label': 'تفويض خاص'},
  ];

  final List<Map<String, String>> idTypes = [
    {'value': 'national_id', 'label': 'هوية وطنية'},
    {'value': 'iqama', 'label': 'إقامة'},
    {'value': 'passport', 'label': 'جواز سفر'},
  ];

  // صلاحيات التفويض (للتفويض المحدود)
  Map<String, bool> permissions = {
    'sign_contracts': false,
    'collect_payments': false,
    'manage_properties': false,
    'handle_maintenance': false,
    'receive_notifications': false,
  };

  @override
  void initState() {
    super.initState();
    // تعيين تواريخ افتراضية
    final now = DateTime.now();
    _startDateController.text = now.toIso8601String().split('T')[0];
    final oneYearLater = now.add(Duration(days: 365));
    _endDateController.text = oneYearLater.toIso8601String().split('T')[0];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('إضافة وكيل جديد'),
        actions: [
          IconButton(
            icon: Icon(Icons.save),
            onPressed: _saveAgent,
            tooltip: 'حفظ الوكيل',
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
              // معلومات الوكيل
              _buildSection(
                title: 'معلومات الوكيل',
                icon: Icons.person,
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: 'اسم الوكيل الكامل *',
                      prefixIcon: Icon(Icons.person_outline),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'يرجى إدخال اسم الوكيل';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: _role,
                    decoration: InputDecoration(
                      labelText: 'الدور *',
                      prefixIcon: Icon(Icons.work),
                      border: OutlineInputBorder(),
                    ),
                    items: roles.map((role) {
                      return DropdownMenuItem(
                        value: role['value'],
                        child: Text(role['label']!),
                      );
                    }).toList(),
                    validator: (value) {
                      if (value == null) {
                        return 'يرجى اختيار الدور';
                      }
                      return null;
                    },
                    onChanged: (value) {
                      setState(() {
                        _role = value;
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
                ],
              ),

              SizedBox(height: 24),

              // معلومات التفويض
              _buildSection(
                title: 'معلومات التفويض',
                icon: Icons.gavel,
                children: [
                  DropdownButtonFormField<String>(
                    value: _authorizationType,
                    decoration: InputDecoration(
                      labelText: 'نوع التفويض *',
                      prefixIcon: Icon(Icons.security),
                      border: OutlineInputBorder(),
                    ),
                    items: authorizationTypes.map((type) {
                      return DropdownMenuItem(
                        value: type['value'],
                        child: Text(type['label']!),
                      );
                    }).toList(),
                    validator: (value) {
                      if (value == null) {
                        return 'يرجى اختيار نوع التفويض';
                      }
                      return null;
                    },
                    onChanged: (value) {
                      setState(() {
                        _authorizationType = value;
                      });
                    },
                  ),
                  SizedBox(height: 16),
                  if (_authorizationType == 'limited')
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'الصلاحيات الممنوحة',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        SizedBox(height: 8),
                        ...permissions.keys.map((key) {
                          return CheckboxListTile(
                            title: Text(_getPermissionLabel(key)),
                            value: permissions[key],
                            onChanged: (value) {
                              setState(() {
                                permissions[key] = value ?? false;
                              });
                            },
                            controlAffinity: ListTileControlAffinity.leading,
                          );
                        }).toList(),
                      ],
                    ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _startDateController,
                          decoration: InputDecoration(
                            labelText: 'تاريخ البدء *',
                            prefixIcon: Icon(Icons.calendar_today),
                            border: OutlineInputBorder(),
                          ),
                          onTap: () => _selectDate(_startDateController),
                          readOnly: true,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'يرجى اختيار تاريخ البدء';
                            }
                            return null;
                          },
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: TextFormField(
                          controller: _endDateController,
                          decoration: InputDecoration(
                            labelText: 'تاريخ الانتهاء *',
                            prefixIcon: Icon(Icons.calendar_today),
                            border: OutlineInputBorder(),
                          ),
                          onTap: () => _selectDate(_endDateController),
                          readOnly: true,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'يرجى اختيار تاريخ الانتهاء';
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 24),

              // ملاحظات
              _buildSection(
                title: 'ملاحظات إضافية',
                icon: Icons.note,
                children: [
                  TextFormField(
                    controller: _notesController,
                    maxLines: 4,
                    decoration: InputDecoration(
                      labelText: 'ملاحظات',
                      prefixIcon: Icon(Icons.note_add),
                      border: OutlineInputBorder(),
                      alignLabelWithHint: true,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 32),

              // معلومات المالك
              Card(
                color: Colors.blue.shade50,
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(Icons.person, color: Colors.blue),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'يتم إضافة الوكيل للمالك:',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade600,
                              ),
                            ),
                            Text(
                              widget.ownerName,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue.shade900,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 24),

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
                      onPressed: _saveAgent,
                      child: Text('حفظ الوكيل'),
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

  String _getPermissionLabel(String key) {
    switch (key) {
      case 'sign_contracts':
        return 'توقيع العقود';
      case 'collect_payments':
        return 'تحصيل المدفوعات';
      case 'manage_properties':
        return 'إدارة العقارات';
      case 'handle_maintenance':
        return 'متابعة الصيانة';
      case 'receive_notifications':
        return 'استلام الإشعارات';
      default:
        return key;
    }
  }

  void _selectDate(TextEditingController controller) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      locale: Locale('ar'),
    );

    if (picked != null) {
      controller.text = picked.toIso8601String().split('T')[0];
    }
  }

  void _saveAgent() {
    if (_formKey.currentState!.validate()) {
      // تجميع بيانات الوكيل
      final agentData = {
        'ownerId': widget.ownerId,
        'name': _nameController.text,
        'phone': _phoneController.text,
        'email': _emailController.text,
        'role': _role,
        'idType': _idType,
        'idNumber': _idNumberController.text,
        'authorizationType': _authorizationType,
        'permissions': _authorizationType == 'limited' ? permissions : null,
        'startDate': _startDateController.text,
        'endDate': _endDateController.text,
        'notes': _notesController.text,
        'createdAt': DateTime.now().toIso8601String(),
      };

      // TODO: إرسال البيانات إلى الخادم
      print('بيانات الوكيل: $agentData');

      // عرض رسالة نجاح
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('تم إضافة الوكيل بنجاح'),
          backgroundColor: Colors.green,
        ),
      );

      // العودة للقائمة بعد 2 ثانية
      Future.delayed(Duration(seconds: 2), () {
        Navigator.pop(context);
      });
    }
  }

  @override
  void dispose() {
    // تنظيف المتحكمات
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _idNumberController.dispose();
    _startDateController.dispose();
    _endDateController.dispose();
    _notesController.dispose();
    super.dispose();
  }
}
