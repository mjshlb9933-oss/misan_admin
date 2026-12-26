import 'package:flutter/material.dart';
import '../services/api_service.dart';

class DepartmentsScreen extends StatefulWidget {
  const DepartmentsScreen({super.key});

  @override
  State<DepartmentsScreen> createState() => _DepartmentsScreenState();
}

class _DepartmentsScreenState extends State<DepartmentsScreen> {
  List<dynamic> _departments = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final result = await ApiService.getDepartments();
    if (!mounted) return;
    setState(() {
      _loading = false;
      _departments = result['departments'] ?? [];
    });
  }

  Future<void> _addDepartment() async {
    final nameCtrl = TextEditingController();
    final managerCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    final descCtrl = TextEditingController();

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('إضافة قسم جديد'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'اسم القسم')),
              TextField(controller: managerCtrl, decoration: const InputDecoration(labelText: 'المدير المكلف')),
              TextField(controller: emailCtrl, decoration: const InputDecoration(labelText: 'الإيميل')),
              TextField(controller: descCtrl, decoration: const InputDecoration(labelText: 'الوصف')),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('إلغاء')),
          ElevatedButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('حفظ')),
        ],
      ),
    );

    if (ok == true && nameCtrl.text.trim().isNotEmpty) {
      final result = await ApiService.addDepartment(
        nameCtrl.text.trim(),
        managerCtrl.text.trim(),
        emailCtrl.text.trim(),
        descCtrl.text.trim(),
      );
      if (!mounted) return;
      if (result['success'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم إضافة القسم')));
        _load();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(result['error'] ?? 'خطأ')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('الأقسام'),
          backgroundColor: const Color(0xFF1A237E),
          foregroundColor: Colors.white,
        ),
        body: _loading
            ? const Center(child: CircularProgressIndicator())
            : _departments.isEmpty
                ? const Center(child: Text('لا توجد أقسام'))
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: _departments.length,
                    itemBuilder: (ctx, i) {
                      final d = _departments[i];
                      return Card(
                        child: ListTile(
                          leading: const Icon(Icons.business, color: Color(0xFF1A237E)),
                          title: Text(d['name'] ?? ''),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (d['manager_name'] != null && d['manager_name'].toString().isNotEmpty)
                                Text('المدير: ${d['manager_name']}'),
                              if (d['manager_email'] != null && d['manager_email'].toString().isNotEmpty)
                                Text('الإيميل: ${d['manager_email']}'),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
        floatingActionButton: FloatingActionButton(
          onPressed: _addDepartment,
          backgroundColor: const Color(0xFF1A237E),
          foregroundColor: Colors.white,
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
