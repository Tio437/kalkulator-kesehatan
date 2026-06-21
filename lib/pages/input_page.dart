// Lokasi file: lib/pages/input_page.dart
import 'package:flutter/material.dart';
import '../utils/health_calculator.dart';
import 'result_page.dart';

class InputPage extends StatefulWidget {
  final VoidCallback toggleTheme;
  const InputPage({super.key, required this.toggleTheme});

  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _ageCtrl = TextEditingController();
  final _heightCtrl = TextEditingController(text: '165');
  final _weightCtrl = TextEditingController(text: '60');
  final _waistCtrl = TextEditingController();
  final _neckCtrl = TextEditingController();

  double _sliderHeight = 165;
  int _weight = 60;
  String _gender = 'Laki-laki';
  String _activity = 'Cukup Aktif';
  String _goal = 'Mempertahankan Berat Badan';

  final List<Map<String, dynamic>> activities = [
    {'title': 'Sangat Santai', 'icon': Icons.bed, 'desc': 'Rebahan & kerja meja'},
    {'title': 'Santai', 'icon': Icons.weekend, 'desc': 'Jarang olahraga'},
    {'title': 'Cukup Aktif', 'icon': Icons.directions_walk, 'desc': 'Olahraga 1-3x/minggu'},
    {'title': 'Aktif', 'icon': Icons.fitness_center, 'desc': 'Olahraga 3-5x/minggu'},
    {'title': 'Sangat Aktif', 'icon': Icons.directions_run, 'desc': 'Atlet / Kerja fisik'},
  ];

  final List<String> goals = [
    'Menurunkan Berat Badan', 'Mempertahankan Berat Badan',
    'Menambah Berat Badan', 'Membentuk Otot'
  ];

  void _syncHeight(String value) {
    double? val = double.tryParse(value);
    if (val != null && val >= 100 && val <= 220) {
      setState(() => _sliderHeight = val);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Kalkulator BMI Pro", style: TextStyle(fontWeight: FontWeight.w800)),
        centerTitle: true,
        actions: [
          IconButton(icon: const Icon(Icons.brightness_6), onPressed: widget.toggleTheme),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          physics: const BouncingScrollPhysics(),
          children: [
            _buildSectionHeader('Data Diri'),
            _buildTextField(_nameCtrl, 'Nama Lengkap', Icons.person),
            const SizedBox(height: 12),
            _buildTextField(_ageCtrl, 'Umur (1-120)', Icons.cake, isNumber: true, validator: (v) {
              int? age = int.tryParse(v ?? '');
              return (age == null || age < 1 || age > 120) ? 'Umur tidak valid' : null;
            }),

            const SizedBox(height: 24),
            _buildSectionHeader('Metrik Utama'),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _buildMetricCard(
                    title: 'Tinggi (cm)',
                    child: Column(
                      children: [
                        TextField(
                          controller: _heightCtrl,
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                          onChanged: _syncHeight,
                          decoration: const InputDecoration(border: InputBorder.none),
                        ),
                        Slider(
                          value: _sliderHeight,
                          min: 100, max: 220,
                          onChanged: (val) {
                            setState(() {
                              _sliderHeight = val;
                              _heightCtrl.text = val.round().toString();
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildMetricCard(
                    title: 'Berat (kg)',
                    child: Column(
                      children: [
                        TextField(
                          controller: _weightCtrl,
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                          onChanged: (v) => _weight = int.tryParse(v) ?? _weight,
                          decoration: const InputDecoration(border: InputBorder.none),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove_circle_outline),
                              onPressed: () => setState(() { _weight--; _weightCtrl.text = _weight.toString(); }),
                            ),
                            IconButton(
                              icon: const Icon(Icons.add_circle_outline),
                              onPressed: () => setState(() { _weight++; _weightCtrl.text = _weight.toString(); }),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),
            _buildSectionHeader('Gender'),
            Row(
              children: [
                Expanded(child: _buildGenderCard('Laki-laki', Icons.male)),
                const SizedBox(width: 16),
                Expanded(child: _buildGenderCard('Perempuan', Icons.female)),
              ],
            ),

            const SizedBox(height: 24),
            _buildSectionHeader('Pengukuran Tambahan (Opsional)'),
            Row(
              children: [
                Expanded(child: _buildTextField(_waistCtrl, 'Pinggang (cm)', Icons.straighten, isNumber: true, validator: (v) => null)),
                const SizedBox(width: 12),
                Expanded(child: _buildTextField(_neckCtrl, 'Leher (cm)', Icons.accessibility, isNumber: true, validator: (v) => null)),
              ],
            ),

            const SizedBox(height: 24),
            _buildSectionHeader('Aktivitas Harian'),
            SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: activities.length,
                itemBuilder: (ctx, i) => _buildActivityCard(activities[i]),
              ),
            ),

            const SizedBox(height: 24),
            _buildSectionHeader('Target Kesehatan'),
            Wrap(
              spacing: 10, runSpacing: 10,
              children: goals.map((g) => ChoiceChip(
                label: Text(g),
                selected: _goal == g,
                onSelected: (sel) => setState(() => _goal = g),
                selectedColor: colorScheme.primaryContainer,
              )).toList(),
            ),

            const SizedBox(height: 40),
            Hero(
              tag: 'calculate_btn',
              child: FilledButton(
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final profile = UserProfile(
                      nama: _nameCtrl.text,
                      umur: int.parse(_ageCtrl.text),
                      berat: _weight,
                      tinggi: _sliderHeight.round(),
                      lingkarPinggang: int.tryParse(_waistCtrl.text) ?? 0,
                      lingkarLeher: int.tryParse(_neckCtrl.text) ?? 0,
                      gender: _gender,
                      aktivitas: _activity,
                      target: _goal,
                    );
                    Navigator.push(context, MaterialPageRoute(
                      builder: (_) => ResultPage(calc: HealthCalculator(profile))
                    ));
                  }
                },
                child: const Text('ANALISIS SEKARANG', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) => Padding(
    padding: const EdgeInsets.only(bottom: 12, left: 4),
    child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey)),
  );

  Widget _buildTextField(TextEditingController ctrl, String hint, IconData icon, {bool isNumber = false, String? Function(String?)? validator}) {
    return TextFormField(
      controller: ctrl,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      validator: validator ?? (v) => v!.isEmpty ? 'Wajib diisi' : null,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
        filled: true,
        fillColor: Theme.of(context).cardColor,
      ),
    );
  }

  Widget _buildMetricCard({required String title, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(children: [Text(title, style: const TextStyle(color: Colors.grey)), const SizedBox(height: 10), child]),
    );
  }

  Widget _buildGenderCard(String title, IconData icon) {
    bool isSel = _gender == title;
    final color = Theme.of(context).colorScheme.primary;
    return GestureDetector(
      onTap: () => setState(() => _gender = title),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSel ? color.withOpacity(0.1) : Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: isSel ? color : Colors.transparent, width: 2),
          boxShadow: isSel ? [BoxShadow(color: color.withOpacity(0.3), blurRadius: 15)] : [],
        ),
        child: Column(
          children: [
            Icon(icon, size: 50, color: isSel ? color : Colors.grey),
            const SizedBox(height: 8),
            Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: isSel ? color : Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityCard(Map<String, dynamic> act) {
    bool isSel = _activity == act['title'];
    final color = Theme.of(context).colorScheme.primary;
    return GestureDetector(
      onTap: () => setState(() => _activity = act['title']),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 140,
        margin: const EdgeInsets.only(right: 12, bottom: 8, top: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSel ? color : Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(act['icon'], color: isSel ? Colors.white : Colors.grey),
            const SizedBox(height: 8),
            Text(act['title'], textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: isSel ? Colors.white : Colors.black87)),
            const SizedBox(height: 4),
            Text(act['desc'], textAlign: TextAlign.center, style: TextStyle(fontSize: 10, color: isSel ? Colors.white70 : Colors.grey)),
          ],
        ),
      ),
    );
  }
}