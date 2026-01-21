import 'package:flutter/material.dart';

// شاشة قائمة وكلاء المالك
// الوظيفة: عرض وإدارة وكلاء المالك
// ترتبط مع: owner_details.dart, add_agent.dart

class AgentsList extends StatefulWidget {
  final int ownerId;
  final String ownerName;

  const AgentsList({Key? key, required this.ownerId, required this.ownerName})
    : super(key: key);

  @override
  State<AgentsList> createState() => _AgentsListState();
}

class _AgentsListState extends State<AgentsList> {
  // قائمة الوكلاء (بيانات وهمية)
  final List<Map<String, dynamic>> agents = [
    {
      'id': 1,
      'name': 'أحمد محمد',
      'role': 'وكيل إداري',
      'phone': '+966511234567',
      'email': 'ahmed@agent.com',
      'authorization': 'كامل',
      'startDate': '2023-01-01',
      'endDate': '2024-12-31',
      'status': 'active',
    },
    {
      'id': 2,
      'name': 'سعيد القحطاني',
      'role': 'وكيل قانوني',
      'phone': '+966512345678',
      'email': 'saed@agent.com',
      'authorization': 'محدود',
      'startDate': '2023-03-15',
      'endDate': '2024-03-15',
      'status': 'active',
    },
    {
      'id': 3,
      'name': 'فاطمة العتيبي',
      'role': 'وكيل مالي',
      'phone': '+966513456789',
      'email': 'fatima@agent.com',
      'authorization': 'محدود',
      'startDate': '2022-11-10',
      'endDate': '2023-11-10',
      'status': 'expired',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('وكلاء المالك'),
            Text(
              widget.ownerName,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: _addAgent,
            tooltip: 'إضافة وكيل جديد',
          ),
        ],
      ),
      body: Column(
        children: [
          // ملخص سريع
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildAgentStat(
                  'إجمالي الوكلاء',
                  agents.length.toString(),
                  Icons.people,
                ),
                _buildAgentStat(
                  'نشطين',
                  agents
                      .where((a) => a['status'] == 'active')
                      .length
                      .toString(),
                  Icons.check_circle,
                  Colors.green,
                ),
                _buildAgentStat(
                  'منتهيين',
                  agents
                      .where((a) => a['status'] == 'expired')
                      .length
                      .toString(),
                  Icons.event_busy,
                  Colors.orange,
                ),
              ],
            ),
          ),

          // قائمة الوكلاء
          Expanded(
            child: agents.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.person_outline,
                          size: 80,
                          color: Colors.grey.shade300,
                        ),
                        SizedBox(height: 16),
                        Text(
                          'لا يوجد وكلاء',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'إضافة وكيل جديد للبدء',
                          style: TextStyle(color: Colors.grey.shade500),
                        ),
                        SizedBox(height: 20),
                        ElevatedButton.icon(
                          onPressed: _addAgent,
                          icon: Icon(Icons.add),
                          label: Text('إضافة أول وكيل'),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: EdgeInsets.all(16),
                    itemCount: agents.length,
                    itemBuilder: (context, index) {
                      return _buildAgentCard(agents[index]);
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addAgent,
        child: Icon(Icons.add),
        backgroundColor: Colors.blue,
      ),
    );
  }

  Widget _buildAgentStat(
    String label,
    String value,
    IconData icon, [
    Color color = Colors.blue,
  ]) {
    return Column(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 20),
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

  Widget _buildAgentCard(Map<String, dynamic> agent) {
    Color statusColor = agent['status'] == 'active'
        ? Colors.green
        : Colors.orange;
    IconData statusIcon = agent['status'] == 'active'
        ? Icons.check_circle
        : Icons.warning;

    return Card(
      margin: EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.person, color: Colors.blue, size: 30),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        agent['name'],
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        agent['role'],
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(statusIcon, size: 12, color: statusColor),
                      SizedBox(width: 4),
                      Text(
                        agent['status'] == 'active' ? 'نشط' : 'منتهي',
                        style: TextStyle(
                          fontSize: 12,
                          color: statusColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'رقم الهاتف',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      Text(
                        agent['phone'],
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'التفويض',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      Text(
                        agent['authorization'],
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'تاريخ البدء',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      Text(
                        agent['startDate'],
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'تاريخ الانتهاء',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      Text(
                        agent['endDate'],
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _callAgent(agent['phone']),
                    icon: Icon(Icons.phone, size: 16),
                    label: Text('اتصال'),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _emailAgent(agent['email']),
                    icon: Icon(Icons.email, size: 16),
                    label: Text('بريد'),
                  ),
                ),
                SizedBox(width: 8),
                IconButton(
                  icon: Icon(Icons.more_vert),
                  onPressed: () => _showAgentOptions(agent),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _addAgent() {
    // TODO: تنفيذ شاشة إضافة وكيل جديد
    print('إضافة وكيل جديد للمالك ${widget.ownerId}');
  }

  void _callAgent(String phone) {
    // TODO: تنفيذ الاتصال بالوكيل
    print('الاتصال بالوكيل $phone');
  }

  void _emailAgent(String email) {
    // TODO: تنفيذ إرسال بريد للوكيل
    print('إرسال بريد للوكيل $email');
  }

  void _showAgentOptions(Map<String, dynamic> agent) {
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
                  _viewAgentDetails(agent['id']);
                },
              ),
              Divider(),
              ListTile(
                leading: Icon(Icons.edit, color: Colors.orange),
                title: Text('تعديل'),
                onTap: () {
                  Navigator.pop(context);
                  _editAgent(agent);
                },
              ),
              Divider(),
              if (agent['status'] == 'active')
                ListTile(
                  leading: Icon(Icons.event_busy, color: Colors.red),
                  title: Text('إنهاء التفويض'),
                  onTap: () {
                    Navigator.pop(context);
                    _terminateAgent(agent);
                  },
                ),
              if (agent['status'] == 'expired')
                ListTile(
                  leading: Icon(Icons.autorenew, color: Colors.green),
                  title: Text('تجديد التفويض'),
                  onTap: () {
                    Navigator.pop(context);
                    _renewAgent(agent);
                  },
                ),
              Divider(),
              ListTile(
                leading: Icon(Icons.delete, color: Colors.red),
                title: Text('حذف', style: TextStyle(color: Colors.red)),
                onTap: () {
                  Navigator.pop(context);
                  _deleteAgent(agent);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _viewAgentDetails(int agentId) {
    // TODO: تنفيذ شاشة تفاصيل الوكيل
    print('عرض تفاصيل الوكيل $agentId');
  }

  void _editAgent(Map<String, dynamic> agent) {
    // TODO: تنفيذ شاشة تعديل الوكيل
    print('تعديل الوكيل ${agent['name']}');
  }

  void _terminateAgent(Map<String, dynamic> agent) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('إنهاء تفويض الوكيل'),
          content: Text(
            'هل أنت متأكد من رغبتك في إنهاء تفويض الوكيل ${agent['name']}؟',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _performTerminateAgent(agent['id']);
              },
              child: Text('إنهاء التفويض'),
            ),
          ],
        );
      },
    );
  }

  void _performTerminateAgent(int agentId) {
    setState(() {
      final index = agents.indexWhere((agent) => agent['id'] == agentId);
      if (index != -1) {
        agents[index]['status'] = 'expired';
        agents[index]['endDate'] = DateTime.now().toIso8601String().split(
          'T',
        )[0];
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('تم إنهاء تفويض الوكيل'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _renewAgent(Map<String, dynamic> agent) {
    // TODO: تنفيذ شاشة تجديد تفويض الوكيل
    print('تجديد تفويض الوكيل ${agent['name']}');
  }

  void _deleteAgent(Map<String, dynamic> agent) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('حذف الوكيل'),
          content: Text(
            'هل أنت متأكد من رغبتك في حذف الوكيل ${agent['name']}؟',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _performDeleteAgent(agent['id']);
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text('حذف'),
            ),
          ],
        );
      },
    );
  }

  void _performDeleteAgent(int agentId) {
    setState(() {
      agents.removeWhere((agent) => agent['id'] == agentId);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('تم حذف الوكيل'), backgroundColor: Colors.green),
    );
  }
}
