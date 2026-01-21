// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:untitled1/api/models/building_model.dart';
// import 'package:untitled1/screens/buildings/building_details.dart';
//
// /**
//  * شاشة عرض العمارات على الخريطة
//  * الوظيفة: عرض جميع العمارات على خريطة تفاعلية مع إمكانية التنقل والبحث
//  * الميزات:
//  * - خريطة تفاعلية مع تحديد المواقع
//  * - علامات (Markers) للعمارات
//  * - معلومات سريعة عند النقر
//  * - البحث عن موقع محدد
//  * - عرض تفاصيل العمارة من الخريطة
//  */
//
// class BuildingMapScreen extends StatefulWidget {
//   final List<Building> buildings;
//
//   const BuildingMapScreen({Key? key, required this.buildings})
//     : super(key: key);
//
//   @override
//   State<BuildingMapScreen> createState() => _BuildingMapScreenState();
// }
//
// class _BuildingMapScreenState extends State<BuildingMapScreen> {
//   late GoogleMapController _mapController;
//   final CameraPosition _initialPosition = CameraPosition(
//     target: LatLng(24.7136, 46.6753), // مركز الرياض
//     zoom: 12,
//   );
//
//   Set<Marker> _markers = {};
//   Building? _selectedBuilding;
//   bool _showList = false;
//
//   @override
//   void initState() {
//     super.initState();
//     _createMarkers();
//   }
//
//   void _createMarkers() {
//     Set<Marker> markers = {};
//
//     for (var building in widget.buildings) {
//       // استخدام إحداثيات عشوائية لأغراض العرض (يجب استبدالها بإحداثيات حقيقية)
//       final lat = 24.7 + (Random().nextDouble() * 0.1);
//       final lng = 46.6 + (Random().nextDouble() * 0.1);
//
//       markers.add(
//         Marker(
//           markerId: MarkerId(building.id),
//           position: LatLng(lat, lng),
//           infoWindow: InfoWindow(
//             title: building.name,
//             snippet: building.address,
//           ),
//           icon: BitmapDescriptor.defaultMarkerWithHue(
//             building.isActive
//                 ? BitmapDescriptor.hueGreen
//                 : BitmapDescriptor.hueOrange,
//           ),
//           onTap: () => _onMarkerTapped(building),
//         ),
//       );
//     }
//
//     setState(() => _markers = markers);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('الخريطة'),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.list),
//             onPressed: () => setState(() => _showList = !_showList),
//             tooltip: 'عرض القائمة',
//           ),
//           IconButton(
//             icon: Icon(Icons.my_location),
//             onPressed: _goToMyLocation,
//             tooltip: 'موقعي',
//           ),
//         ],
//       ),
//
//       body: Stack(
//         children: [
//           // الخريطة
//           GoogleMap(
//             initialCameraPosition: _initialPosition,
//             markers: _markers,
//             onMapCreated: (controller) => _mapController = controller,
//             myLocationEnabled: true,
//             myLocationButtonEnabled: false,
//             zoomControlsEnabled: false,
//           ),
//
//           // زر موقعي
//           Positioned(
//             bottom: 100,
//             right: 16,
//             child: FloatingActionButton(
//               onPressed: _goToMyLocation,
//               child: Icon(Icons.my_location),
//               mini: true,
//             ),
//           ),
//
//           // زر التكبير
//           Positioned(
//             bottom: 160,
//             right: 16,
//             child: Column(
//               children: [
//                 FloatingActionButton(
//                   onPressed: _zoomIn,
//                   child: Icon(Icons.add),
//                   mini: true,
//                 ),
//                 SizedBox(height: 8),
//                 FloatingActionButton(
//                   onPressed: _zoomOut,
//                   child: Icon(Icons.remove),
//                   mini: true,
//                 ),
//               ],
//             ),
//           ),
//
//           // لوحة البحث
//           Positioned(top: 16, left: 16, right: 16, child: _buildSearchBar()),
//
//           // تفاصيل العمارة المحددة
//           if (_selectedBuilding != null) _buildBuildingInfoCard(),
//
//           // القائمة المنزلقة
//           if (_showList) _buildBuildingsList(),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildSearchBar() {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(30),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             blurRadius: 10,
//             offset: Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Icon(Icons.search, color: Colors.grey),
//           SizedBox(width: 8),
//           Expanded(
//             child: TextField(
//               decoration: InputDecoration(
//                 hintText: 'ابحث عن موقع...',
//                 border: InputBorder.none,
//               ),
//               onChanged: _searchLocation,
//             ),
//           ),
//           IconButton(
//             icon: Icon(Icons.filter_list),
//             onPressed: _showFilters,
//             color: Colors.grey,
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildBuildingInfoCard() {
//     final building = _selectedBuilding!;
//
//     return Positioned(
//       bottom: 16,
//       left: 16,
//       right: 16,
//       child: Card(
//         elevation: 8,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         child: Padding(
//           padding: EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 children: [
//                   CircleAvatar(
//                     radius: 30,
//                     backgroundColor: AppColors.primary.withOpacity(0.1),
//                     child: Icon(
//                       Icons.apartment,
//                       color: AppColors.primary,
//                       size: 30,
//                     ),
//                   ),
//                   SizedBox(width: 12),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           building.name,
//                           style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         SizedBox(height: 4),
//                         Row(
//                           children: [
//                             Icon(
//                               Icons.location_on,
//                               size: 14,
//                               color: Colors.grey,
//                             ),
//                             SizedBox(width: 4),
//                             Expanded(
//                               child: Text(
//                                 building.address,
//                                 style: TextStyle(color: Colors.grey),
//                                 maxLines: 2,
//                                 overflow: TextOverflow.ellipsis,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//
//               SizedBox(height: 12),
//
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   _buildInfoChip('${building.totalUnits} وحدة', Icons.home),
//                   _buildInfoChip(building.type, Icons.category),
//                   _buildInfoChip(
//                     building.isActive ? 'نشط' : 'غير نشط',
//                     building.isActive
//                         ? Icons.check_circle
//                         : Icons.remove_circle,
//                   ),
//                 ],
//               ),
//
//               SizedBox(height: 16),
//
//               Row(
//                 children: [
//                   Expanded(
//                     child: OutlinedButton.icon(
//                       onPressed: () => _getDirections(building),
//                       icon: Icon(Icons.directions),
//                       label: Text('الاتجاهات'),
//                     ),
//                   ),
//                   SizedBox(width: 8),
//                   Expanded(
//                     child: ElevatedButton.icon(
//                       onPressed: () => _viewBuildingDetails(building),
//                       icon: Icon(Icons.info_outline),
//                       label: Text('تفاصيل'),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildBuildingsList() {
//     return Positioned(
//       top: 80,
//       left: 16,
//       right: 16,
//       bottom: 16,
//       child: Card(
//         elevation: 8,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         child: Column(
//           children: [
//             Padding(
//               padding: EdgeInsets.all(16),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     'العمارات (${widget.buildings.length})',
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                   IconButton(
//                     icon: Icon(Icons.close),
//                     onPressed: () => setState(() => _showList = false),
//                   ),
//                 ],
//               ),
//             ),
//             Divider(height: 1),
//             Expanded(
//               child: ListView.builder(
//                 padding: EdgeInsets.all(8),
//                 itemCount: widget.buildings.length,
//                 itemBuilder: (context, index) {
//                   final building = widget.buildings[index];
//                   return ListTile(
//                     leading: Container(
//                       width: 40,
//                       height: 40,
//                       decoration: BoxDecoration(
//                         color: building.isActive
//                             ? Colors.green.withOpacity(0.1)
//                             : Colors.orange.withOpacity(0.1),
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       alignment: Alignment.center,
//                       child: Icon(
//                         Icons.apartment,
//                         color: building.isActive ? Colors.green : Colors.orange,
//                       ),
//                     ),
//                     title: Text(building.name),
//                     subtitle: Text(
//                       building.address,
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                     trailing: Chip(
//                       label: Text('${building.totalUnits}'),
//                       backgroundColor: AppColors.primary.withOpacity(0.1),
//                     ),
//                     onTap: () => _focusOnBuilding(building, index),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildInfoChip(String text, IconData icon) {
//     return Chip(
//       label: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, size: 14),
//           SizedBox(width: 4),
//           Text(text, style: TextStyle(fontSize: 12)),
//         ],
//       ),
//       backgroundColor: Colors.grey[50],
//     );
//   }
//
//   void _onMarkerTapped(Building building) {
//     setState(() => _selectedBuilding = building);
//   }
//
//   void _focusOnBuilding(Building building, int index) {
//     final marker = _markers.elementAt(index);
//     _mapController.animateCamera(CameraUpdate.newLatLng(marker.position));
//     setState(() {
//       _selectedBuilding = building;
//       _showList = false;
//     });
//   }
//
//   void _goToMyLocation() {
//     // TODO: تحديد موقع المستخدم
//   }
//
//   void _zoomIn() {
//     _mapController.animateCamera(CameraUpdate.zoomIn());
//   }
//
//   void _zoomOut() {
//     _mapController.animateCamera(CameraUpdate.zoomOut());
//   }
//
//   void _searchLocation(String query) {
//     // TODO: تنفيذ البحث عن مواقع
//   }
//
//   void _showFilters() {
//     showModalBottomSheet(
//       context: context,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (context) {
//         return Container(
//           padding: EdgeInsets.all(20),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Text(
//                 'تصفية العمارات',
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               SizedBox(height: 20),
//               // إضافة خيارات التصفية هنا
//               ElevatedButton(
//                 onPressed: () => Navigator.pop(context),
//                 child: Text('تطبيق التصفية'),
//                 style: ElevatedButton.styleFrom(
//                   minimumSize: Size(double.infinity, 50),
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   void _getDirections(Building building) {
//     // TODO: فتح تطبيق الخرائط للاتجاهات
//   }
//
//   void _viewBuildingDetails(Building building) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => BuildingDetailsScreen(buildingId: building.id),
//       ),
//     );
//   }
// }
