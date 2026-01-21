import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/app.dart';

class AddBuildingScreen extends StatefulWidget {
  final Function(BuildingData)? onSave;

  const AddBuildingScreen({Key? key, this.onSave}) : super(key: key);

  @override
  State<AddBuildingScreen> createState() => _AddBuildingScreenState();
}

class _AddBuildingScreenState extends State<AddBuildingScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  bool _showLocationFields = false;

  // Controllers for form fields
  final TextEditingController _ownerIdController = TextEditingController();
  final TextEditingController _agencyIdController = TextEditingController();
  final TextEditingController _buildingNameController = TextEditingController();
  final TextEditingController _addressLine1Controller = TextEditingController();
  final TextEditingController _addressLine2Controller = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _stateController = TextEditingController();
  final TextEditingController _postalCodeController = TextEditingController();
  final TextEditingController _countryController = TextEditingController();
  final TextEditingController _latitudeController = TextEditingController();
  final TextEditingController _longitudeController = TextEditingController();
  final TextEditingController _floorsController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  // Focus nodes
  final List<FocusNode> _focusNodes = List.generate(13, (index) => FocusNode());

  @override
  void dispose() {
    // Dispose all controllers
    _ownerIdController.dispose();
    _agencyIdController.dispose();
    _buildingNameController.dispose();
    _addressLine1Controller.dispose();
    _addressLine2Controller.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _postalCodeController.dispose();
    _countryController.dispose();
    _latitudeController.dispose();
    _longitudeController.dispose();
    _floorsController.dispose();
    _notesController.dispose();

    // Dispose all focus nodes
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _buildBody(),
      backgroundColor: Colors.grey[50],
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: const Text(
        'إضافة عمارة جديدة',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.white,
          fontSize: 18,
        ),
      ),
      backgroundColor: AppColors.primary,
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () => Navigator.of(context).pop(),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.save, color: Colors.white),
          onPressed: _saveBuilding,
          tooltip: 'حفظ',
        ),
      ],
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFormCard(),
            const SizedBox(height: 16),
            _buildLocationCard(),
            const SizedBox(height: 16),
            _buildNotesCard(),
            const SizedBox(height: 32),
            _buildActionButtons(),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildFormCard() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader(icon: Icons.apartment, title: 'معلومات أساسية'),
            const SizedBox(height: 20),
            _buildTextField(
              controller: _buildingNameController,
              focusNode: _focusNodes[0],
              label: 'اسم العمارة *',
              hintText: 'أدخل اسم العمارة',
              prefixIcon: Icons.apartment_outlined,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'يرجى إدخال اسم العمارة';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildTextField(
                    controller: _ownerIdController,
                    focusNode: _focusNodes[1],
                    label: 'رقم المالك *',
                    hintText: 'رقم هوية المالك',
                    prefixIcon: Icons.person_outline,
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'يرجى إدخال رقم المالك';
                      }
                      if (int.tryParse(value) == null) {
                        return 'يرجى إدخال رقم صحيح';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildTextField(
                    controller: _agencyIdController,
                    focusNode: _focusNodes[2],
                    label: 'رقم الوكالة',
                    hintText: 'اختياري',
                    prefixIcon: Icons.business_outlined,
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _floorsController,
              focusNode: _focusNodes[3],
              label: 'عدد الطوابق',
              hintText: 'أدخل عدد الطوابق',
              prefixIcon: Icons.stairs_outlined,
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value != null && value.isNotEmpty) {
                  final floors = int.tryParse(value);
                  if (floors == null || floors <= 0) {
                    return 'يرجى إدخال عدد صحيح موجب';
                  }
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationCard() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildSectionHeader(
                  icon: Icons.location_on,
                  title: 'العنوان والموقع',
                ),
                IconButton(
                  icon: Icon(
                    _showLocationFields ? Icons.expand_less : Icons.expand_more,
                    color: AppColors.primary,
                  ),
                  onPressed: () {
                    setState(() {
                      _showLocationFields = !_showLocationFields;
                    });
                  },
                  tooltip: _showLocationFields ? 'إخفاء' : 'إظهار',
                ),
              ],
            ),
            if (_showLocationFields) ...[
              const SizedBox(height: 20),
              _buildTextField(
                controller: _addressLine1Controller,
                focusNode: _focusNodes[4],
                label: 'عنوان الشارع 1 *',
                hintText: 'الشارع والرقم',
                prefixIcon: Icons.home_outlined,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'يرجى إدخال العنوان الرئيسي';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              _buildTextField(
                controller: _addressLine2Controller,
                focusNode: _focusNodes[5],
                label: 'عنوان الشارع 2',
                hintText: 'تفاصيل إضافية (اختياري)',
                prefixIcon: Icons.home_work_outlined,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _cityController,
                      focusNode: _focusNodes[6],
                      label: 'المدينة *',
                      hintText: 'اسم المدينة',
                      prefixIcon: Icons.location_city_outlined,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'يرجى إدخال المدينة';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTextField(
                      controller: _stateController,
                      focusNode: _focusNodes[7],
                      label: 'المحافظة',
                      hintText: 'اسم المحافظة',
                      prefixIcon: Icons.flag_outlined,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _postalCodeController,
                      focusNode: _focusNodes[8],
                      label: 'الرمز البريدي',
                      hintText: '00000',
                      prefixIcon: Icons.local_post_office_outlined,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTextField(
                      controller: _countryController,
                      focusNode: _focusNodes[9],
                      label: 'الدولة',
                      hintText: 'اسم الدولة',
                      prefixIcon: Icons.public_outlined,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _buildSectionHeader(
                icon: Icons.gps_fixed,
                title: 'الإحداثيات الجغرافية',
                subtitle: 'لتمثيل الموقع على الخريطة',
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _latitudeController,
                      focusNode: _focusNodes[10],
                      label: 'خط العرض',
                      hintText: '00.0000000',
                      prefixIcon: Icons.north_outlined,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9\.\-]')),
                      ],
                      validator: (value) {
                        if (value != null && value.isNotEmpty) {
                          final lat = double.tryParse(value);
                          if (lat == null || lat < -90 || lat > 90) {
                            return 'خط العرض يجب أن يكون بين -90 و 90';
                          }
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTextField(
                      controller: _longitudeController,
                      focusNode: _focusNodes[11],
                      label: 'خط الطول',
                      hintText: '00.0000000',
                      prefixIcon: Icons.east_outlined,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9\.\-]')),
                      ],
                      validator: (value) {
                        if (value != null && value.isNotEmpty) {
                          final lng = double.tryParse(value);
                          if (lng == null || lng < -180 || lng > 180) {
                            return 'خط الطول يجب أن يكون بين -180 و 180';
                          }
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildLocationButtons(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildNotesCard() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader(icon: Icons.notes, title: 'ملاحظات إضافية'),
            const SizedBox(height: 16),
            _buildTextArea(
              controller: _notesController,
              focusNode: _focusNodes[12],
              label: 'ملاحظات',
              hintText: 'أدخل أي ملاحظات إضافية...',
              maxLines: 5,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader({
    required IconData icon,
    required String title,
    String? subtitle,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppColors.primary, size: 20),
            ),
            const SizedBox(width: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.only(right: 52),
            child: Text(
              subtitle,
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String label,
    required String hintText,
    required IconData prefixIcon,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    String? Function(String?)? validator,
    bool enabled = true,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: focusNode.hasFocus ? AppColors.primary : Colors.grey[300]!,
              width: focusNode.hasFocus ? 1.5 : 1,
            ),
            color: enabled ? Colors.white : Colors.grey[100],
          ),
          child: TextFormField(
            controller: controller,
            focusNode: focusNode,
            keyboardType: keyboardType,
            inputFormatters: inputFormatters,
            validator: validator,
            enabled: enabled,
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: TextStyle(color: Colors.grey[500]),
              prefixIcon: Icon(prefixIcon, color: Colors.grey[600]),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
            ),
            style: const TextStyle(fontSize: 14),
          ),
        ),
      ],
    );
  }

  Widget _buildTextArea({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String label,
    required String hintText,
    int maxLines = 3,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: focusNode.hasFocus ? AppColors.primary : Colors.grey[300]!,
              width: focusNode.hasFocus ? 1.5 : 1,
            ),
            color: Colors.white,
          ),
          child: TextFormField(
            controller: controller,
            focusNode: focusNode,
            maxLines: maxLines,
            validator: validator,
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: TextStyle(color: Colors.grey[500]),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.all(16),
            ),
            style: const TextStyle(fontSize: 14),
          ),
        ),
      ],
    );
  }

  Widget _buildLocationButtons() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: _getCurrentLocation,
            icon: const Icon(Icons.gps_fixed, size: 18),
            label: const Text('الموقع الحالي'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              side: BorderSide(color: AppColors.primary),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: _openMapPicker,
            icon: const Icon(Icons.map_outlined, size: 18),
            label: const Text('اختيار من الخريطة'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              side: BorderSide(color: AppColors.primary),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: _saveBuilding,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 2,
            ),
            child: _isLoading
                ? SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : const Text(
                    'حفظ العمارة',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton(
            onPressed: () => Navigator.of(context).pop(),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              side: BorderSide(color: Colors.grey[400]!),
            ),
            child: const Text(
              'إلغاء',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _saveBuilding() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // إخفاء لوحة المفاتيح
    FocusScope.of(context).unfocus();

    setState(() => _isLoading = true);

    try {
      final buildingData = BuildingData(
        ownerId: int.parse(_ownerIdController.text.trim()),
        agencyId: _agencyIdController.text.trim().isNotEmpty
            ? int.parse(_agencyIdController.text.trim())
            : null,
        buildingName: _buildingNameController.text.trim(),
        addressLine1: _addressLine1Controller.text.trim(),
        addressLine2: _addressLine2Controller.text.trim(),
        city: _cityController.text.trim(),
        state: _stateController.text.trim(),
        postalCode: _postalCodeController.text.trim(),
        country: _countryController.text.trim(),
        latitude: _latitudeController.text.trim().isNotEmpty
            ? double.parse(_latitudeController.text.trim())
            : null,
        longitude: _longitudeController.text.trim().isNotEmpty
            ? double.parse(_longitudeController.text.trim())
            : null,
        numberOfFloors: _floorsController.text.trim().isNotEmpty
            ? int.parse(_floorsController.text.trim())
            : null,
        notes: _notesController.text.trim(),
      );

      // استدعاء callback الحفظ
      widget.onSave?.call(buildingData);

      // عرض رسالة نجاح
      _showSuccessMessage();

      // العودة للشاشة السابقة بعد تأخير قصير
      await Future.delayed(const Duration(milliseconds: 1500));
      if (mounted) {
        Navigator.of(context).pop(buildingData);
      }
    } catch (e) {
      _showErrorMessage('حدث خطأ: ${e.toString()}');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _getCurrentLocation() {
    // TODO: Implement current location获取
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('جاري تحديد الموقع الحالي...'),
        backgroundColor: AppColors.primary,
      ),
    );
  }

  void _openMapPicker() {
    // TODO: Implement map picker
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('فتح خريطة لاختيار الموقع...'),
        backgroundColor: AppColors.primary,
      ),
    );
  }

  void _showSuccessMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white, size: 20),
            SizedBox(width: 8),
            Text('تم حفظ العمارة بنجاح'),
          ],
        ),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _showErrorMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.white, size: 20),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

class BuildingData {
  final int ownerId;
  final int? agencyId;
  final String buildingName;
  final String addressLine1;
  final String? addressLine2;
  final String city;
  final String? state;
  final String? postalCode;
  final String? country;
  final double? latitude;
  final double? longitude;
  final int? numberOfFloors;
  final String? notes;

  BuildingData({
    required this.ownerId,
    this.agencyId,
    required this.buildingName,
    required this.addressLine1,
    this.addressLine2,
    required this.city,
    this.state,
    this.postalCode,
    this.country,
    this.latitude,
    this.longitude,
    this.numberOfFloors,
    this.notes,
  });

  Map<String, dynamic> toJson() {
    return {
      'owner_id': ownerId,
      'agency_id': agencyId,
      'building_name': buildingName,
      'address_line1': addressLine1,
      'address_line2': addressLine2,
      'city': city,
      'state': state,
      'postal_code': postalCode,
      'country': country,
      'latitude': latitude,
      'longitude': longitude,
      'number_of_floors': numberOfFloors,
      'notes': notes,
    };
  }
}
