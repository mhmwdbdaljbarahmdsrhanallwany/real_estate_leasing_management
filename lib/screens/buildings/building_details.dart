import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../app/app.dart';

class BuildingDetailsScreen extends StatefulWidget {
  final int buildingId;
  final Map<String, dynamic> buildingData;

  const BuildingDetailsScreen({
    Key? key,
    required this.buildingId,
    required this.buildingData,
  }) : super(key: key);

  @override
  State<BuildingDetailsScreen> createState() => _BuildingDetailsScreenState();
}

class _BuildingDetailsScreenState extends State<BuildingDetailsScreen> {
  int _currentTab = 0;
  bool _isLoading = false;
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    _loadBuildingDetails();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _loadBuildingDetails() async {
    if (mounted) {
      setState(() => _isLoading = true);
      await Future.delayed(const Duration(seconds: 1));
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final building = widget.buildingData;
    final int totalUnits = building['totalUnits'] as int;
    final int occupiedUnits = building['occupiedUnits'] as int;

    final double occupancyRate = totalUnits > 0
        ? (occupiedUnits / totalUnits) * 100
        : 0.0;

    final int availableUnits = totalUnits - occupiedUnits;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      extendBodyBehindAppBar: true,
      body: _isLoading
          ? _buildLoadingScreen()
          : CustomScrollView(
              slivers: [
                _buildAppBar(building),
                _buildContent(building, occupancyRate, availableUnits),
              ],
            ),
      floatingActionButton: _buildFloatingActionButtons(building),
    );
  }

  Widget _buildLoadingScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(color: AppColors.primary),
          const SizedBox(height: 16),
          const Text(
            'جاري تحميل التفاصيل...',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  SliverAppBar _buildAppBar(Map<String, dynamic> building) {
    return SliverAppBar(
      expandedHeight: 250,
      pinned: true,
      stretch: true,
      backgroundColor: AppColors.primary,
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: const [StretchMode.zoomBackground],
        background: Stack(
          fit: StackFit.expand,
          children: [
            // صورة الخلفية
            Image.network(
              building['imageUrl'] as String,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(color: AppColors.primary),
            ),
            // Gradient overlay
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.black.withOpacity(0.8),
                    Colors.transparent,
                    Colors.transparent,
                  ],
                ),
              ),
            ),
            // المعلومات في الأسفل
            Positioned(
              left: 20,
              right: 20,
              bottom: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    building['name'] as String,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        color: Colors.white.withOpacity(0.8),
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          building['address'] as String,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 14,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _buildStatusChip(building['status'] as String),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.star_border,
                              color: Colors.amber,
                              size: 16,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${building['rating'] ?? 4.8}',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      leading: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.3),
          borderRadius: BorderRadius.circular(12),
        ),
        child: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      actions: [
        Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.3),
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            icon: const Icon(Icons.share_outlined, color: Colors.white),
            onPressed: () => _shareBuilding(building),
          ),
        ),
        Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.3),
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            icon: const Icon(Icons.edit_outlined, color: Colors.white),
            onPressed: () => _editBuilding(building),
          ),
        ),
      ],
    );
  }

  Widget _buildStatusChip(String status) {
    final (Color color, Color backgroundColor) = _getStatusColors(status);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(_getStatusIcon(status), size: 14, color: color),
          const SizedBox(width: 6),
          Text(
            status,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'نشط':
        return Icons.check_circle_outline;
      case 'قيد الصيانة':
        return Icons.build_outlined;
      case 'غير نشط':
        return Icons.pause_circle_outline;
      default:
        return Icons.help_outline;
    }
  }

  SliverToBoxAdapter _buildContent(
    Map<String, dynamic> building,
    double occupancyRate,
    int availableUnits,
  ) {
    return SliverToBoxAdapter(
      child: Column(
        children: [
          _buildTabs(),
          _buildTabContent(building, occupancyRate, availableUnits),
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildTabs() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildTabItem(0, Icons.info_outline, 'المعلومات'),
          _buildTabItem(1, Icons.people_outline, 'الوحدات'),
          _buildTabItem(2, Icons.attach_money_outlined, 'المالية'),
          _buildTabItem(3, Icons.document_scanner_outlined, 'المستندات'),
        ],
      ),
    );
  }

  Widget _buildTabItem(int index, IconData icon, String label) {
    final isSelected = _currentTab == index;

    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() => _currentTab = index);
          _pageController.animateToPage(
            index,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isSelected ? AppColors.primary : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: isSelected ? AppColors.primary : Colors.grey[600],
                size: 20,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? AppColors.primary : Colors.grey[600],
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabContent(
    Map<String, dynamic> building,
    double occupancyRate,
    int availableUnits,
  ) {
    return SizedBox(
      height: 500,
      child: PageView(
        controller: _pageController,
        onPageChanged: (index) => setState(() => _currentTab = index),
        children: [
          _buildInfoTab(building),
          _buildUnitsTab(building, occupancyRate, availableUnits),
          _buildFinancialTab(building),
          _buildDocumentsTab(building),
        ],
      ),
    );
  }

  Widget _buildInfoTab(Map<String, dynamic> building) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInfoCard(
            title: 'معلومات الاتصال',
            icon: Icons.contact_phone_outlined,
            children: [
              _buildInfoItem(
                Icons.person_outline,
                'المالك',
                building['owner'] as String,
              ),
              _buildInfoItem(
                Icons.phone_outlined,
                'الهاتف',
                building['phone'] as String,
              ),
              _buildInfoItem(
                Icons.email_outlined,
                'البريد',
                building['email'] ?? 'owner@example.com',
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildInfoCard(
            title: 'تفاصيل الموقع',
            icon: Icons.location_on_outlined,
            children: [
              _buildInfoItem(
                Icons.location_city_outlined,
                'المدينة',
                building['city'] as String,
              ),
              _buildInfoItem(
                Icons.flag_outlined,
                'المحافظة',
                building['state'] as String,
              ),
              _buildInfoItem(
                Icons.local_post_office_outlined,
                'الرمز البريدي',
                building['postalCode'] ?? '12345',
              ),
              _buildInfoItem(
                Icons.public_outlined,
                'الدولة',
                building['country'] ?? 'اليمن',
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildInfoCard(
            title: 'التفاصيل الفنية',
            icon: Icons.engineering_outlined,
            children: [
              _buildInfoItem(
                Icons.stairs_outlined,
                'عدد الطوابق',
                '${building['floors'] ?? 0}',
              ),
              _buildInfoItem(
                Icons.meeting_room_outlined,
                'عدد الوحدات',
                '${building['totalUnits']}',
              ),
              _buildInfoItem(
                Icons.calendar_today_outlined,
                'تاريخ الإنشاء',
                building['createdAt'] as String,
              ),
              _buildInfoItem(
                Icons.update_outlined,
                'آخر تحديث',
                building['updatedAt'] ?? '2024-03-20',
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildInfoCard(
            title: 'الإحداثيات الجغرافية',
            icon: Icons.gps_fixed_outlined,
            children: [
              Row(
                children: [
                  Expanded(
                    child: _buildInfoItem(
                      Icons.north_outlined,
                      'خط العرض',
                      building['latitude']?.toString() ?? '15.3694°',
                    ),
                  ),
                  Expanded(
                    child: _buildInfoItem(
                      Icons.east_outlined,
                      'خط الطول',
                      building['longitude']?.toString() ?? '44.1910°',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 120,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    color: Colors.grey[200],
                    child: Center(
                      child: Icon(
                        Icons.map_outlined,
                        size: 40,
                        color: Colors.grey[400],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: AppColors.primary, size: 20),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.grey[600]),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: TextStyle(color: Colors.grey[600], fontSize: 14),
            ),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildUnitsTab(
    Map<String, dynamic> building,
    double occupancyRate,
    int availableUnits,
  ) {
    final units = [
      {
        'number': '101',
        'type': 'سكنية',
        'status': 'مشغولة',
        'tenant': 'محمد علي',
        'rent': building['monthlyRent'] ~/ (building['totalUnits'] as int),
      },
      {
        'number': '102',
        'type': 'سكنية',
        'status': 'مشغولة',
        'tenant': 'أحمد حسن',
        'rent': building['monthlyRent'] ~/ (building['totalUnits'] as int),
      },
      {
        'number': '103',
        'type': 'تجارية',
        'status': 'متاحة',
        'tenant': '-',
        'rent':
            (building['monthlyRent'] ~/ (building['totalUnits'] as int)) * 2,
      },
      {
        'number': '201',
        'type': 'سكنية',
        'status': 'مشغولة',
        'tenant': 'سالم محمد',
        'rent': building['monthlyRent'] ~/ (building['totalUnits'] as int),
      },
      {
        'number': '202',
        'type': 'سكنية',
        'status': 'قيد الصيانة',
        'tenant': '-',
        'rent': building['monthlyRent'] ~/ (building['totalUnits'] as int),
      },
    ];

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
            children: [
              _buildStatCard(
                title: 'إجمالي الوحدات',
                value: '${building['totalUnits']}',
                icon: Icons.meeting_room_outlined,
                color: Colors.blue,
              ),
              const SizedBox(width: 12),
              _buildStatCard(
                title: 'مشغولة',
                value: '${building['occupiedUnits']}',
                icon: Icons.people_outline,
                color: Colors.green,
              ),
              const SizedBox(width: 12),
              _buildStatCard(
                title: 'متاحة',
                value: '$availableUnits',
                icon: Icons.event_available_outlined,
                color: Colors.orange,
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: units.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final unit = units[index];
              final currencyFormat = NumberFormat.currency(
                symbol: 'ريال ',
                decimalDigits: 0,
              );

              return Card(
                elevation: 1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: _getUnitColor(
                            unit['status']!,
                          ).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(
                            unit['number']!,
                            style: TextStyle(
                              color: _getUnitColor(unit['status']!),
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'الوحدة ${unit['number']}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'نوع: ${unit['type']}',
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: _getUnitColor(
                                unit['status']!,
                              ).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              unit['status']!,
                              style: TextStyle(
                                color: _getUnitColor(unit['status']!),
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            unit['tenant']!,
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            currencyFormat.format(unit['rent']),
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Color _getUnitColor(String status) {
    switch (status) {
      case 'مشغولة':
        return Colors.green;
      case 'متاحة':
        return Colors.blue;
      case 'قيد الصيانة':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Expanded(
      child: Card(
        elevation: 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(icon, size: 18, color: color),
                  ),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFinancialTab(Map<String, dynamic> building) {
    final currencyFormat = NumberFormat.currency(
      symbol: 'ريال ',
      decimalDigits: 0,
    );

    final annualRevenue = (building['monthlyRent'] as double) * 12;
    final expenses = building['expenses'] ?? 50000.0;
    final netProfit = annualRevenue - expenses;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Card(
            elevation: 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildFinancialItem(
                    'الإيجار الشهري',
                    currencyFormat.format(building['monthlyRent']),
                    Icons.attach_money_outlined,
                    Colors.green,
                  ),
                  const SizedBox(height: 16),
                  _buildFinancialItem(
                    'إجمالي الإيرادات السنوية',
                    currencyFormat.format(annualRevenue),
                    Icons.trending_up_outlined,
                    Colors.blue,
                  ),
                  const SizedBox(height: 16),
                  _buildFinancialItem(
                    'المصروفات السنوية',
                    currencyFormat.format(expenses),
                    Icons.trending_down_outlined,
                    Colors.orange,
                  ),
                  const SizedBox(height: 16),
                  _buildFinancialItem(
                    'صافي الربح السنوي',
                    currencyFormat.format(netProfit),
                    Icons.account_balance_wallet_outlined,
                    netProfit > 0 ? Colors.purple : Colors.red,
                  ),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'تاريخ المدفوعات',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: 5,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final months = ['يناير', 'فبراير', 'مارس', 'أبريل', 'مايو'];
                    return Card(
                      elevation: 1,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        leading: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: index < 3
                                ? Colors.green.withOpacity(0.1)
                                : Colors.red.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            index < 3
                                ? Icons.check_circle_outline
                                : Icons.pending_outlined,
                            color: index < 3 ? Colors.green : Colors.red,
                          ),
                        ),
                        title: Text(
                          'دفعة ${months[index]}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          index < 3 ? 'مدفوعة' : 'مستحقة',
                          style: TextStyle(
                            color: index < 3 ? Colors.green : Colors.red,
                          ),
                        ),
                        trailing: Text(
                          currencyFormat.format(building['monthlyRent']),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFinancialItem(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 20, color: color),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            label,
            style: TextStyle(fontSize: 14, color: Colors.grey[700]),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildDocumentsTab(Map<String, dynamic> building) {
    final documents = [
      {
        'name': 'عقد الملكية',
        'date': building['createdAt'] as String,
        'size': '2.5 MB',
      },
      {'name': 'رخصة البناء', 'date': '2023-02-20', 'size': '1.8 MB'},
      {'name': 'الصك الشرعي', 'date': '2023-03-10', 'size': '3.2 MB'},
      {'name': 'تصميم العمارة', 'date': '2023-04-05', 'size': '5.1 MB'},
      {'name': 'عقود الإيجار', 'date': '2024-01-12', 'size': '4.3 MB'},
    ];

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _uploadDocument(building),
                  icon: const Icon(Icons.upload_outlined, size: 18),
                  label: const Text('رفع مستند'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _viewAllDocuments(building),
                  icon: const Icon(Icons.folder_open_outlined, size: 18),
                  label: const Text('جميع المستندات'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    side: BorderSide(color: Colors.grey[400]!),
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: documents.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final doc = documents[index];
              return Card(
                elevation: 1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.description_outlined,
                      color: Colors.blue,
                    ),
                  ),
                  title: Text(
                    doc['name']!,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    '${doc['date']!} • ${doc['size']!}',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.download_outlined),
                    onPressed: () => _downloadDocument(doc['name']!),
                    color: AppColors.primary,
                  ),
                  onTap: () => _viewDocument(doc['name']!),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFloatingActionButtons(Map<String, dynamic> building) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 'add_unit_${building['id']}',
            onPressed: () => _addUnit(building),
            backgroundColor: Colors.white,
            elevation: 2,
            child: Icon(Icons.add, color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          FloatingActionButton(
            heroTag: 'collect_payment_${building['id']}',
            onPressed: () => _collectPayment(building),
            backgroundColor: Colors.white,
            elevation: 2,
            child: Icon(
              Icons.monetization_on_outlined,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 12),
          FloatingActionButton.extended(
            heroTag: 'main_action_${building['id']}',
            onPressed: () => _quickAction(building),
            backgroundColor: AppColors.primary,
            elevation: 4,
            icon: const Icon(Icons.flash_on_outlined, color: Colors.white),
            label: const Text(
              'إجراء سريع',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _shareBuilding(Map<String, dynamic> building) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('مشاركة'),
        content: Text('مشاركة معلومات عمارة ${building['name']}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('تمت مشاركة معلومات ${building['name']}'),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            child: const Text('مشاركة'),
          ),
        ],
      ),
    );
  }

  void _editBuilding(Map<String, dynamic> building) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('فتح تعديل عمارة ${building['name']}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _uploadDocument(Map<String, dynamic> building) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('رفع مستند جديد لعمارة ${building['name']}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _viewAllDocuments(Map<String, dynamic> building) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('عرض جميع مستندات ${building['name']}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _downloadDocument(String fileName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('تنزيل المستند: $fileName'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _viewDocument(String fileName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('عرض المستند: $fileName'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _addUnit(Map<String, dynamic> building) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('إضافة وحدة جديدة لعمارة ${building['name']}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _collectPayment(Map<String, dynamic> building) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('تحصيل دفعة لعمارة ${building['name']}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _quickAction(Map<String, dynamic> building) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'إجراء سريع - ${building['name']}',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
          ),
          _buildQuickActionItem(
            Icons.add,
            'إضافة وحدة جديدة',
            () => _addUnit(building),
          ),
          _buildQuickActionItem(
            Icons.payment,
            'تسجيل دفعة',
            () => _collectPayment(building),
          ),
          _buildQuickActionItem(Icons.note_add, 'إضافة ملاحظة', () {}),
          _buildQuickActionItem(Icons.report, 'تقرير شهرى', () {}),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildQuickActionItem(
    IconData icon,
    String label,
    VoidCallback onTap,
  ) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(label),
      onTap: () {
        Navigator.of(context).pop();
        onTap();
      },
    );
  }

  (Color, Color) _getStatusColors(String status) {
    switch (status) {
      case 'نشط':
        return (Colors.green[700]!, Colors.green[50]!);
      case 'قيد الصيانة':
        return (Colors.orange[700]!, Colors.orange[50]!);
      case 'غير نشط':
        return (Colors.red[700]!, Colors.red[50]!);
      default:
        return (Colors.grey[700]!, Colors.grey[50]!);
    }
  }
}
