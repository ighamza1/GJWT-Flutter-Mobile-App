import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({Key? key}) : super(key: key);

  @override
  _AdminDashboardScreenState createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  List<Map<String, dynamic>> donations = [];
  final _name = TextEditingController();
  final _amount = TextEditingController();
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  int get totalReceived => donations.fold(0, (s, d) => s + (d['amount'] as int));
  int get totalUsed => 900000; // placeholder; ideally stored
  int get remaining => totalReceived - totalUsed;

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('isAdmin');
    if (mounted) Navigator.pushReplacementNamed(context, '/');
  }

  void _addDonation() {
    if (_name.text.isEmpty || _amount.text.isEmpty || _selectedDate == null || _selectedTime == null) return;
    final dt = DateTime(
      _selectedDate!.year,
      _selectedDate!.month,
      _selectedDate!.day,
      _selectedTime!.hour,
      _selectedTime!.minute,
    );
    setState(() {
      donations.insert(0, {
        'name': _name.text,
        'amount': int.tryParse(_amount.text) ?? 0,
        'datetime': dt,
      });
      _name.clear();
      _amount.clear();
      _selectedDate = null;
      _selectedTime = null;
    });
  }

  Future<void> _pickDate() async {
    final d = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(2020), lastDate: DateTime(2100));
    if (d != null && mounted) setState(() => _selectedDate = d);
  }

  Future<void> _pickTime() async {
    final t = await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (t != null && mounted) setState(() => _selectedTime = t);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        actions: [IconButton(icon: const Icon(Icons.logout), onPressed: _logout)],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: ListView(
          children: [
            Row(
              children: [
                Expanded(child: _statCard('Total Received', 'PKR $totalReceived', Colors.green)),
                const SizedBox(width: 8),
                Expanded(child: _statCard('Total Used', 'PKR $totalUsed', Colors.red)),
                const SizedBox(width: 8),
                Expanded(child: _statCard('Remaining', 'PKR $remaining', Colors.amber)),
              ],
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    const Text('Add Donation', style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Row(children: [
                      Expanded(child: TextField(controller: _name, decoration: const InputDecoration(hintText: 'Donor Name'))),
                      const SizedBox(width: 8),
                      Expanded(child: TextField(controller: _amount, keyboardType: TextInputType.number, decoration: const InputDecoration(hintText: 'Amount'))),
                    ]),
                    const SizedBox(height: 8),
                    Row(children: [
                      ElevatedButton(onPressed: _pickDate, child: Text(_selectedDate == null ? 'Pick Date' : _selectedDate!.toLocal().toIso8601String().split('T').first)),
                      const SizedBox(width: 8),
                      ElevatedButton(onPressed: _pickTime, child: Text(_selectedTime == null ? 'Pick Time' : _selectedTime!.format(context))),
                      const Spacer(),
                      ElevatedButton(
                        onPressed: _addDonation,
                        child: const Text('Add'),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                      ),
                    ]),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text('Recent Donations', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ...donations.map((d) => ListTile(
                  title: Text('${d['name']} - PKR ${d['amount']}'),
                  subtitle: Text('${(d['datetime'] as DateTime).toLocal()}'),
                )),
          ],
        ),
      ),
    );
  }

  Widget _statCard(String title, String value, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(color: color, fontSize: 18, fontWeight: FontWeight.bold)),
        ]),
      ),
    );
  }
}