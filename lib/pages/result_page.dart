// Lokasi file: lib/pages/result_page.dart
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../utils/health_calculator.dart';

class ResultPage extends StatelessWidget {
  final HealthCalculator calc;

  const ResultPage({super.key, required this.calc});

  Map<String, dynamic> _getBmiStatus(double bmi) {
    if (bmi < 18.5) return {'label': 'Kurus', 'color': Colors.orange, 'msg': 'Tingkatkan asupan kalori bernutrisi dan lakukan latihan beban untuk menambah massa otot.'};
    if (bmi < 25.0) return {'label': 'Normal', 'color': Colors.green, 'msg': 'Luar biasa! Pertahankan pola makan seimbang dan olahraga rutin 3-4 kali per minggu.'};
    if (bmi < 30.0) return {'label': 'Overweight', 'color': Colors.amber.shade800, 'msg': 'Disarankan mengurangi konsumsi kalori harian (defisit) dan meningkatkan kardio.'};
    return {'label': 'Obesitas', 'color': Colors.red, 'msg': 'Segera konsultasikan dengan ahli gizi. Fokus pada defisit kalori dan olahraga ringan konsisten.'};
  }

  @override
  Widget build(BuildContext context) {
    final status = _getBmiStatus(calc.bmi);
    final macros = calc.macros;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Kesehatan'),
        // Tombol PDF sudah dihapus agar tidak eror
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [status['color'] as Color, (status['color'] as Color).withOpacity(0.6)]),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Column(
                children: [
                  const Text('BMI SCORE', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 2)),
                  const SizedBox(height: 10),
                  Text(calc.bmi.toStringAsFixed(1), style: const TextStyle(fontSize: 64, fontWeight: FontWeight.w900, color: Colors.white)),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(20)),
                    child: Text((status['label'] as String).toUpperCase(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  )
                ],
              ),
            ),
            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: (status['color'] as Color).withOpacity(0.1), borderRadius: BorderRadius.circular(20), border: Border.all(color: (status['color'] as Color).withOpacity(0.5))),
              child: Row(
                children: [
                  Icon(Icons.insights, color: status['color'] as Color, size: 30),
                  const SizedBox(width: 16),
                  Expanded(child: Text(status['msg'] as String, style: const TextStyle(fontWeight: FontWeight.w500))),
                ],
              ),
            ),
            const SizedBox(height: 20),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 16, mainAxisSpacing: 16,
              childAspectRatio: 0.85,
              children: [
                _buildInfoCard(context, 'Body Fat', '${calc.bodyFat.toStringAsFixed(1)}%', Icons.water_drop, 'Estimasi kasar'),
                _buildInfoCard(context, 'Air Minum', '${calc.waterIntake.toStringAsFixed(1)} L', Icons.local_drink, 'Target harian'),
                _buildInfoCard(context, 'TDEE', '${calc.tdee}', Icons.local_fire_department, 'Total kalori terbakar'),
                _buildInfoCard(context, 'Target Berat', '${calc.idealWeight.toStringAsFixed(1)} kg', Icons.monitor_weight, 'Selisih ${(calc.profile.berat - calc.idealWeight).abs().toStringAsFixed(1)} kg'),
              ],
            ),
            const SizedBox(height: 24),

            const Text('Komposisi Makronutrien', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(30)),
              child: Column(
                children: [
                  Text('Target Kalori: ${calc.targetKalori} Kkal', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 200,
                    child: PieChart(
                      PieChartData(
                        sectionsSpace: 4,
                        centerSpaceRadius: 40,
                        sections: [
                          PieChartSectionData(color: Colors.redAccent, value: macros['protein']!.toDouble(), title: '${macros['protein']}g\nProtein', radius: 60, titleStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white)),
                          PieChartSectionData(color: Colors.blueAccent, value: macros['carbs']!.toDouble(), title: '${macros['carbs']}g\nKarbo', radius: 60, titleStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white)),
                          PieChartSectionData(color: Colors.amber, value: macros['fat']!.toDouble(), title: '${macros['fat']}g\nLemak', radius: 60, titleStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context, String title, String value, IconData icon, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40, color: Theme.of(context).colorScheme.primary),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(subtitle, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        ],
      ),
    );
  }
}