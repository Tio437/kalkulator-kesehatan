class UserProfile {
  final String nama;
  final int umur, berat, tinggi, lingkarPinggang, lingkarLeher;
  final String gender, aktivitas, target;

  UserProfile({
    required this.nama, required this.umur, required this.berat,
    required this.tinggi, required this.lingkarPinggang,
    required this.lingkarLeher, required this.gender,
    required this.aktivitas, required this.target,
  });
}

class HealthCalculator {
  final UserProfile profile;

  HealthCalculator(this.profile);

  // Perbaikan: Menggunakan perkalian manual pengganti pow()
  double get bmi {
    double tinggiMeter = profile.tinggi / 100;
    return profile.berat / (tinggiMeter * tinggiMeter);
  }

  double get bodyFat {
    int genderFactor = profile.gender == 'Laki-laki' ? 1 : 0;
    return (1.20 * bmi) + (0.23 * profile.umur) - (10.8 * genderFactor) - 5.4;
  }

  double get bmr {
    if (profile.gender == 'Laki-laki') {
      return (10 * profile.berat) + (6.25 * profile.tinggi) - (5 * profile.umur) + 5;
    } else {
      return (10 * profile.berat) + (6.25 * profile.tinggi) - (5 * profile.umur) - 161;
    }
  }

  int get tdee {
    double multiplier = 1.2; 
    switch (profile.aktivitas) {
      case 'Santai': multiplier = 1.375; break;
      case 'Cukup Aktif': multiplier = 1.55; break;
      case 'Aktif': multiplier = 1.725; break;
      case 'Sangat Aktif': multiplier = 1.9; break;
    }
    return (bmr * multiplier).round();
  }

  int get targetKalori {
    int currentTdee = tdee;
    switch (profile.target) {
      case 'Menurunkan Berat Badan': return currentTdee - 500;
      case 'Menambah Berat Badan': return currentTdee + 500;
      case 'Membentuk Otot': return currentTdee + 300;
      default: return currentTdee;
    }
  }

  Map<String, int> get macros {
    int calories = targetKalori;
    bool isBulking = profile.target == 'Membentuk Otot';
    
    double pRatio = isBulking ? 0.35 : 0.30;
    double cRatio = isBulking ? 0.40 : 0.45;
    double fRatio = 0.25;

    return {
      'protein': ((calories * pRatio) / 4).round(),
      'carbs': ((calories * cRatio) / 4).round(),
      'fat': ((calories * fRatio) / 9).round(),
    };
  }

  double get waterIntake => (profile.berat * 35) / 1000; 

  // Perbaikan: Menggunakan perkalian manual pengganti pow()
  double get idealWeight {
    double tinggiMeter = profile.tinggi / 100;
    return 22 * (tinggiMeter * tinggiMeter);
  }
}