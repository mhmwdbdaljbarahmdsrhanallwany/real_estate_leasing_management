import 'package:flutter/material.dart';

import '../../api/functionsapi/funaction.dart';
import '../../api/link/links.dart';
import '../../app/app.dart';
import '../../app/routes.dart';
import 'building_details.dart';

class BuildingsListScreen extends StatefulWidget {
  const BuildingsListScreen({Key? key}) : super(key: key);

  @override
  State<BuildingsListScreen> createState() => _BuildingsListScreenState();
}

class _BuildingsListScreenState extends State<BuildingsListScreen> {
  bool isLoading = false;
  ApiService apiService = ApiService();

  final TextEditingController _searchController = TextEditingController();
  String _filterStatus = 'الكل';
  String _filterArea = 'الكل';
  bool _gridView = true;

  List<Map<String, dynamic>> _buildings = [];
  final List<String> _statusList = ['الكل', 'نشط', 'غير نشط', 'قيد الصيانة'];
  final List<String> _areaList = ['الكل', 'الشمال', 'الجنوب', 'الشرق', 'الغرب'];

  @override
  void initState() {
    super.initState();
    fetchBuildings();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> fetchBuildings() async {
    if (mounted) {
      setState(() => isLoading = true);
    }

    try {
      var response = await apiService.getRequest(ApiLinks.Getbuilding);

      if (response['status'] == "success" && response['data'] != null) {
        final List<dynamic> data = response['data'];

        setState(() {
          _buildings = data.map<Map<String, dynamic>>((item) {
            if (item is Map<String, dynamic>) {
              return _formatBuildingData(item);
            } else if (item is Map) {
              return _formatBuildingData(Map<String, dynamic>.from(item));
            } else {
              return _createEmptyBuilding();
            }
          }).toList();
        });

        print("✅ تم تحميل ${_buildings.length} عمارة من API");
      } else {
        print("❌ لا توجد بيانات أو status ليس success");
        setState(() => _buildings = []);
      }
    } catch (e) {
      print("❌ حدث خطأ في تحميل البيانات: $e");
      setState(() => _buildings = []);
    }

    if (mounted) {
      setState(() => isLoading = false);
    }
  }

  Map<String, dynamic> _formatBuildingData(Map<String, dynamic> apiData) {
    return {
      'id': apiData['building_id'] ?? 0,
      'name': apiData['building_name']?.toString() ?? 'عمارة بدون اسم',
      'address': _getAddress(apiData),
      'status': _getStatus(apiData),
      'area': apiData['area'] ?? 'غير محدد',
      'totalUnits': apiData['total_units'] ?? apiData['number_of_floors'] ?? 0,
      'occupiedUnits': apiData['occupied_units'] ?? 0,
      'monthlyRent': (apiData['monthly_rent'] ?? apiData['rent_amount'] ?? 0.0)
          .toDouble(),
      'imageUrl':
          apiData['image_url'] ??
          apiData['building_image'] ??
          'https://via.placeholder.com/400x200/4CAF50/FFFFFF?text=عمارة',
      'owner': apiData['owner_name'] ?? 'مالك غير معروف',
      'phone': apiData['owner_phone'] ?? '+967 000 000 000',
      'createdAt': apiData['created_at'] ?? '2023-01-01',
      'floors': apiData['number_of_floors'] ?? 0,
      'city': apiData['city'] ?? 'غير محدد',
      'state': apiData['state'] ?? 'غير محدد',
    };
  }

  String _getAddress(Map<String, dynamic> apiData) {
    final address1 = apiData['address_line1']?.toString();
    final address2 = apiData['address_line2']?.toString();

    if (address1 != null && address1.isNotEmpty) {
      if (address2 != null && address2.isNotEmpty) {
        return '$address1، $address2';
      }
      return address1;
    }

    return apiData['city']?.toString() ?? 'عنوان غير محدد';
  }

  String _getStatus(Map<String, dynamic> apiData) {
    final status = apiData['status']?.toString();
    if (status == 'active' || status == 'نشط') return 'نشط';
    if (status == 'inactive' || status == 'غير نشط') return 'غير نشط';
    if (status == 'maintenance' || status == 'صيانة') return 'قيد الصيانة';
    return 'نشط';
  }

  Map<String, dynamic> _createEmptyBuilding() {
    return {
      'id': 0,
      'name': 'عمارة غير معروفة',
      'address': 'عنوان غير محدد',
      'status': 'نشط',
      'area': 'غير محدد',
      'totalUnits': 0,
      'occupiedUnits': 0,
      'monthlyRent': 0.0,
      'imageUrl':
          'https://via.placeholder.com/400x200/4CAF50/FFFFFF?text=عمارة',
      'owner': 'مالك غير معروف',
      'phone': '+967 000 000 000',
      'createdAt': '2023-01-01',
      'floors': 0,
      'city': 'غير محدد',
      'state': 'غير محدد',
    };
  }

  @override
  Widget build(BuildContext context) {
    final filteredBuildings = _filterBuildings();
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 400;

    return Scaffold(
      appBar: _buildAppBar(),
      body: SafeArea(
        child: Column(
          children: [
            _buildFilterSection(),
            Expanded(child: _buildContent(filteredBuildings, isSmallScreen)),
          ],
        ),
      ),
      floatingActionButton: _buildFloatingActionButton(),
    );
  }

  // ================================ التصميم الأساسي ================================

  /// تصميم شريط العنوان
  AppBar _buildAppBar() {
    return AppBar(
      title: const Text(
        'إدارة العمارات',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.white,
          fontSize: 18,
        ),
      ),
      backgroundColor: AppColors.primary,
      centerTitle: true,
      actions: [
        // زر تبديل طريقة العرض
        IconButton(
          icon: Icon(
            _gridView ? Icons.list_outlined : Icons.grid_view_outlined,
            color: Colors.white,
            size: 22,
          ),
          onPressed: () => setState(() => _gridView = !_gridView),
          tooltip: _gridView ? 'عرض كقائمة' : 'عرض كشبكة',
          padding: const EdgeInsets.all(8),
          constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
        ),
        // زر الخريطة
        IconButton(
          icon: const Icon(Icons.map_outlined, color: Colors.white, size: 22),
          onPressed: _openMapView,
          tooltip: 'عرض على الخريطة',
          padding: const EdgeInsets.all(8),
          constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
        ),
      ],
    );
  }

  /// تصميم قسم الفلاتر والبحث
  Widget _buildFilterSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey[200]!, width: 1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSearchField(),
          const SizedBox(height: 12),
          _buildFilterDropdowns(),
        ],
      ),
    );
  }

  /// تصميم حقل البحث
  Widget _buildSearchField() {
    return Container(
      height: 48, // ارتفاع ثابت للحقل
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'ابحث عن عمارة...',
          hintStyle: const TextStyle(fontSize: 14, color: Colors.grey),
          prefixIcon: Icon(Icons.search, color: Colors.grey[600], size: 22),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear, color: Colors.grey, size: 20),
                  onPressed: () {
                    _searchController.clear();
                    setState(() {});
                  },
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 40,
                    minHeight: 40,
                  ),
                  tooltip: 'مسح البحث',
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
        style: const TextStyle(fontSize: 14),
        onChanged: (value) => setState(() {}),
      ),
    );
  }

  /// تصميم قوائم الفلترة
  Widget _buildFilterDropdowns() {
    return Row(
      children: [
        Expanded(
          child: _buildDropdown(
            value: _filterStatus,
            items: _statusList,
            onChanged: (value) => setState(() => _filterStatus = value!),
            hint: 'حالة العمارة',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildDropdown(
            value: _filterArea,
            items: _areaList,
            onChanged: (value) => setState(() => _filterArea = value!),
            hint: 'المنطقة',
          ),
        ),
      ],
    );
  }

  /// تصميم قائمة منسدلة عامة
  Widget _buildDropdown({
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    required String hint,
  }) {
    return Container(
      height: 48, // ارتفاع ثابت للقائمة المنسدلة
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          items: items
              .map(
                (item) => DropdownMenuItem(
                  value: item,
                  child: Text(
                    item,
                    style: const TextStyle(fontSize: 14),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              )
              .toList(),
          onChanged: onChanged,
          isExpanded: true,
          icon: const Icon(Icons.arrow_drop_down, color: Colors.grey, size: 24),
          dropdownColor: Colors.white,
          elevation: 2,
          borderRadius: BorderRadius.circular(8),
          style: const TextStyle(color: Colors.black87),
        ),
      ),
    );
  }

  /// تصميم المحتوى الرئيسي
  Widget _buildContent(
    List<Map<String, dynamic>> filteredBuildings,
    bool isSmallScreen,
  ) {
    if (isLoading) {
      return _buildLoadingWidget();
    }

    if (filteredBuildings.isEmpty) {
      return _buildEmptyState();
    }

    return _gridView
        ? _buildGridView(filteredBuildings, isSmallScreen)
        : _buildListView(filteredBuildings);
  }

  /// تصميم العرض الشبكي
  Widget _buildGridView(
    List<Map<String, dynamic>> buildings,
    bool isSmallScreen,
  ) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: isSmallScreen ? 1 : 2, // عمود واحد للشاشات الصغيرة
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: isSmallScreen ? 1.6 : 0.85, // نسبة العرض للارتفاع
        mainAxisExtent: isSmallScreen
            ? 200
            : null, // ارتفاع ثابت للشاشات الصغيرة
      ),
      itemCount: buildings.length,
      itemBuilder: (context, index) {
        final building = buildings[index];
        final totalUnits = building['totalUnits'] is int
            ? building['totalUnits'] as int
            : 0;

        return BuildingGridCard(
          building: building,
          totalUnits: totalUnits, // ✅ تمرير فقط عدد الشقق
          onViewDetails: () => _navigateToBuildingDetails(building),
        );
      },
    );
  }

  /// تصميم العرض القائم
  Widget _buildListView(List<Map<String, dynamic>> buildings) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: buildings.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final building = buildings[index];
        final totalUnits = building['totalUnits'] is int
            ? building['totalUnits'] as int
            : 0;

        return BuildingListCard(
          building: building,
          totalUnits: totalUnits, // تمرير فقط عدد الشقق
          onViewDetails: () => _navigateToBuildingDetails(building),
        );
      },
    );
  }

  List<Map<String, dynamic>> _filterBuildings() {
    return _buildings.where((building) {
      final searchText = _searchController.text.trim().toLowerCase();
      final buildingName = building['name']?.toString().toLowerCase() ?? '';
      final buildingAddress =
          building['address']?.toString().toLowerCase() ?? '';

      final matchesSearch =
          searchText.isEmpty ||
          buildingName.contains(searchText) ||
          buildingAddress.contains(searchText);

      final buildingStatus = building['status']?.toString() ?? '';
      final matchesStatus =
          _filterStatus == 'الكل' || buildingStatus == _filterStatus;

      final buildingArea = building['area']?.toString() ?? '';
      final matchesArea = _filterArea == 'الكل' || buildingArea == _filterArea;

      return matchesSearch && matchesStatus && matchesArea;
    }).toList();
  }

  /// تصميم واجهة التحميل
  Widget _buildLoadingWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 40,
            height: 40,
            child: CircularProgressIndicator(
              color: AppColors.primary,
              strokeWidth: 3,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'جاري تحميل البيانات من الخادم...',
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),
        ],
      ),
    );
  }

  /// تصميم واجهة عدم وجود بيانات
  Widget _buildEmptyState() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.apartment_outlined, size: 80, color: Colors.grey[300]),
            const SizedBox(height: 20),
            const Text(
              'لا توجد عمارات',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                _searchController.text.isNotEmpty
                    ? 'لم يتم العثور على نتائج للبحث'
                    : 'اضغط على زر الإضافة لإنشاء عمارة جديدة',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[500],
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: fetchBuildings,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'إعادة تحميل البيانات',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// تصميم زر الإضافة العائم
  FloatingActionButton _buildFloatingActionButton() {
    return FloatingActionButton.extended(
      onPressed: () {
        Navigator.pushNamed(context, Routes.addBuilding);
      },
      icon: const Icon(Icons.add, color: Colors.white, size: 22),
      label: const Text(
        'إضافة عمارة',
        style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
      ),
      backgroundColor: AppColors.primary,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  void _navigateToBuildingDetails(Map<String, dynamic> building) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => BuildingDetailsScreen(
          buildingId: building['id'] as int,
          buildingData: building,
        ),
      ),
    );
  }

  void _openMapView() {
    print('فتح الخريطة');
  }
}

// ================================ بطاقة العرض الشبكي ================================

class BuildingGridCard extends StatelessWidget {
  final Map<String, dynamic> building;
  final int totalUnits; // ✅ فقط عدد الشقق
  final VoidCallback onViewDetails;

  const BuildingGridCard({
    Key? key,
    required this.building,
    required this.totalUnits,
    required this.onViewDetails,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey[200]!, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildImageSection(), // ✅ صورة العمارة
          Padding(
            padding: const EdgeInsets.all(12),
            child: _buildInfoSection(), // ✅ المعلومات الأساسية
          ),
        ],
      ),
    );
  }

  /// تصميم قسم الصورة
  Widget _buildImageSection() {
    final imageUrl = building['imageUrl']?.toString() ?? '';

    return Stack(
      children: [
        Container(
          height: 110, // ارتفاع ثابت للصورة
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            color: Colors.grey[200],
            image: imageUrl.isNotEmpty
                ? DecorationImage(
                    image: NetworkImage(imageUrl),
                    fit: BoxFit.cover,
                  )
                : null,
          ),
          child: imageUrl.isEmpty ? _buildPlaceholderImage() : null,
        ),
        Positioned(top: 8, right: 8, child: _buildViewDetailsButton()),
      ],
    );
  }

  /// تصميم صورة بديلة
  Widget _buildPlaceholderImage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.apartment, size: 40, color: Colors.grey[400]),
          const SizedBox(height: 1),
          Text(
            building['name']?.toString() ?? 'عمارة',
            style: TextStyle(color: Colors.grey[600], fontSize: 12),
          ),
        ],
      ),
    );
  }

  /// تصميم زر عرض التفاصيل
  Widget _buildViewDetailsButton() {
    return GestureDetector(
      onTap: onViewDetails,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: const Icon(
          Icons.remove_red_eye_outlined,
          size: 16,
          color: Colors.black87,
        ),
      ),
    );
  }

  /// تصميم قسم المعلومات الأساسية
  Widget _buildInfoSection() {
    final buildingName = building['name']?.toString() ?? 'عمارة بدون اسم';
    final buildingAddress = building['address']?.toString() ?? 'عنوان غير محدد';
    final buildingStatus = building['status']?.toString() ?? 'نشط';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ✅ اسم العمارة والحالة فقط
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                buildingName,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  overflow: TextOverflow.ellipsis,
                ),
                maxLines: 1,
              ),
            ),
            _buildStatusChip(buildingStatus),
          ],
        ),
        const SizedBox(height: 3),
        // ✅ العنوان فقط
        Row(
          children: [
            Icon(Icons.location_on_outlined, size: 14, color: Colors.grey[600]),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                buildingAddress,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                  overflow: TextOverflow.ellipsis,
                ),
                maxLines: 1,
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        // ✅ عدد الشقق فقط
        _buildUnitsInfo(),
      ],
    );
  }

  /// تصميم عرض عدد الشقق
  Widget _buildUnitsInfo() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 0),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.blue[100]!, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.meeting_room_outlined, size: 14, color: Colors.blue[700]),
          const SizedBox(width: 6),
          Text(
            '$totalUnits شقة',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Colors.blue[700],
            ),
          ),
        ],
      ),
    );
  }

  /// تصميم شريط الحالة
  Widget _buildStatusChip(String status) {
    Color color;
    Color backgroundColor;

    switch (status) {
      case 'نشط':
        color = Colors.green[700]!;
        backgroundColor = Colors.green[50]!;
        break;
      case 'قيد الصيانة':
        color = Colors.orange[700]!;
        backgroundColor = Colors.orange[50]!;
        break;
      case 'غير نشط':
        color = Colors.red[700]!;
        backgroundColor = Colors.red[50]!;
        break;
      default:
        color = Colors.grey[700]!;
        backgroundColor = Colors.grey[50]!;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withOpacity(0.3), width: 1),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 10,
          letterSpacing: -0.2,
        ),
      ),
    );
  }
}

// ================================ بطاقة العرض القائم ================================

class BuildingListCard extends StatelessWidget {
  final Map<String, dynamic> building;
  final int totalUnits; //  فقط عدد الشقق
  final VoidCallback onViewDetails;

  const BuildingListCard({
    Key? key,
    required this.building,
    required this.totalUnits,
    required this.onViewDetails,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey[200]!, width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            _buildThumbnail(), //  صورة مصغرة
            const SizedBox(width: 12),
            Expanded(
              child: _buildInfo(), //  المعلومات الأساسية
            ),
            _buildViewDetailsButton(), // زر التفاصيل
          ],
        ),
      ),
    );
  }

  /// تصميم الصورة المصغرة
  Widget _buildThumbnail() {
    final imageUrl = building['imageUrl']?.toString() ?? '';

    return Container(
      width: 60,
      height: 40,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.grey[100],
        image: imageUrl.isNotEmpty
            ? DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover)
            : null,
      ),
      child: imageUrl.isEmpty
          ? const Icon(Icons.apartment, color: Colors.grey, size: 24)
          : null,
    );
  }

  /// تصميم زر عرض التفاصيل
  Widget _buildViewDetailsButton() {
    return GestureDetector(
      onTap: onViewDetails,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey[300]!),
        ),
        child: const Icon(
          Icons.remove_red_eye_outlined,
          size: 18,
          color: Colors.grey,
        ),
      ),
    );
  }

  /// تصميم قسم المعلومات الأساسية
  Widget _buildInfo() {
    final buildingName = building['name']?.toString() ?? 'عمارة بدون اسم';
    final buildingAddress = building['address']?.toString() ?? 'عنوان غير محدد';
    final buildingStatus = building['status']?.toString() ?? 'نشط';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //  اسم العمارة والحالة
        Row(
          children: [
            Expanded(
              child: Text(
                buildingName,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),
            _buildStatusChip(buildingStatus),
          ],
        ),
        const SizedBox(height: 6),
        //  العنوان
        Row(
          children: [
            Icon(Icons.location_on_outlined, size: 12, color: Colors.grey[600]),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                buildingAddress,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                  overflow: TextOverflow.ellipsis,
                ),
                maxLines: 1,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        //عدد الشقق فقط
        _buildUnitsBadge(),
      ],
    );
  }

  //   تصميم شارة عدد الشقق
  Widget _buildUnitsBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.meeting_room_outlined, size: 12, color: Colors.blue[700]),
          const SizedBox(width: 4),
          Text(
            '$totalUnits شقة',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Colors.blue[700],
            ),
          ),
        ],
      ),
    );
  }

  //   تصميم شريط الحالة
  Widget _buildStatusChip(String status) {
    Color color;
    Color backgroundColor;

    switch (status) {
      case 'نشط':
        color = Colors.green[700]!;
        backgroundColor = Colors.green[50]!;
        break;
      case 'قيد الصيانة':
        color = Colors.orange[700]!;
        backgroundColor = Colors.orange[50]!;
        break;
      case 'غير نشط':
        color = Colors.red[700]!;
        backgroundColor = Colors.red[50]!;
        break;
      default:
        color = Colors.grey[700]!;
        backgroundColor = Colors.grey[50]!;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withOpacity(0.3), width: 1),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 10,
          letterSpacing: -0.2,
        ),
      ),
    );
  }
}
