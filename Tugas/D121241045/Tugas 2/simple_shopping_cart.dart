void main() {
  // Data produk
  List<Map<String, dynamic>> produk = [
    {'nama': 'Baju', 'harga': 450000, 'jumlah': 2},
    {'nama': 'Celana', 'harga': 600000, 'jumlah': 3},
    {'nama': 'Sepatu', 'harga': 2000000, 'jumlah': 1},
  ];

  int totalBelanja = 0;

  print('=== SIMPLE SHOPPING CART ===\n');

  // Loop untuk menampilkan produk
  for (var item in produk) {
    String nama = item['nama'];
    int harga = item['harga'];
    int jumlah = item['jumlah'];

    int subtotal = hitungSubtotal(harga, jumlah);

    totalBelanja += subtotal;

    print('Produk   : $nama');
    print('Harga    : Rp$harga');
    print('Jumlah   : $jumlah');
    print('Subtotal : Rp$subtotal');
    print('----------------------------');
  }

  double diskon = hitungDiskon(totalBelanja);
  double totalBayar = totalBelanja - diskon;

  print('\nTotal Belanja : Rp$totalBelanja');
  print('Diskon        : Rp${diskon.toInt()}');
  print('Total Bayar   : Rp${totalBayar.toInt()}');
}

// Function menghitung subtotal
int hitungSubtotal(int harga, int jumlah) {
  return harga * jumlah;
}

// Function menentukan diskon
double hitungDiskon(int total) {
  if (total >= 500000) {
    return total * 0.10;
  } else if (total >= 250000) {
    return total * 0.05;
  } else {
    return 0;
  }
}