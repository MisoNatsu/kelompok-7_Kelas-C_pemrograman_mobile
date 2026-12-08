void main() {
  // Menyimpan data mahasiswa
  List<Map<String, dynamic>> mahasiswa = [
    {'nama': 'Awal', 'nilai': 85, 'kehadiran': 60},
    {'nama': 'Randy', 'nilai': 75, 'kehadiran': 80},
    {'nama': 'Nahdah', 'nilai': 90, 'kehadiran': 80},
    {'nama': 'Afif', 'nilai': 50, 'kehadiran': 100},
  ];

  print('=== STUDENT GRADE TRACKER ===\n');

  // Loop untuk membaca setiap mahasiswa
  for (var data in mahasiswa) {
    String nama = data['nama'];
    int nilai = data['nilai'];
    int kehadiran = data['kehadiran'];

    String grade = tentukanGrade(nilai);
    String status = tentukanStatus(nilai, kehadiran);

    print('Nama       : $nama');
    print('Nilai      : $nilai');
    print('Kehadiran  : $kehadiran%');
    print('Grade      : $grade');
    print('Status     : $status');
    print('----------------------------');
  }
}

// Function untuk menentukan grade
String tentukanGrade(int nilai) {
  if (nilai >= 85) {
    return 'A';
  } else if (nilai >= 75) {
    return 'B';
  } else if (nilai >= 65) {
    return 'C';
  } else if (nilai >= 55) {
    return 'D';
  } else {
    return 'E';
  }
}

// Function untuk menentukan kelulusan
String tentukanStatus(int nilai, int kehadiran) {
  if (nilai >= 60 && kehadiran >= 75) {
    return 'Lulus';
  } else {
    return 'Tidak Lulus';
  }
}