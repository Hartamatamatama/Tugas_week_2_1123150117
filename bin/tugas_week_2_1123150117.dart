// Import library untuk input/output (membaca dari keyboard dan menampilkan ke layar)
import 'dart:io';

// Fungsi untuk membaca angka dari user dengan validasi
double _readNumber(String label) {
  while (true) {
    // Loop terus sampai dapat angka yang valid
    stdout.write('$label: '); // Tampilkan label tanpa newline
    final input = stdin.readLineSync(); // Baca input dari keyboard
    if (input == null) continue; // Jika input kosong, ulang lagi
    final value = double.tryParse(input.trim()); // Coba ubah string jadi angka
    if (value != null) return value; // Jika berhasil, kembalikan angkanya
    print(
      'Input tidak valid. Masukkan angka.',
    ); // Jika gagal, tampilkan pesan error
  }
}

// Fungsi utama program
void main() {
  while (true) {
    // Loop utama program, berjalan terus sampai user pilih keluar
    // Tampilkan menu kalkulator
    print('\n=== Kalkulator Sederhana ===');
    print('1) Tambah');
    print('2) Kurang');
    print('3) Kali');
    print('4) Bagi');
    print('5) Keluar');
    stdout.write('Pilih [1-5]: '); // Minta user pilih menu
    final pilih = stdin
        .readLineSync()
        ?.trim(); // Baca pilihan user dan hapus spasi

    // Jika user pilih keluar, hentikan program
    if (pilih == '5') {
      print('Bye!');
      return; // Keluar dari program
    }

    // Minta user masukkan 2 angka untuk dihitung
    final a = _readNumber('Masukkan angka pertama');
    final b = _readNumber('Masukkan angka kedua');

    // Lakukan operasi sesuai pilihan user
    switch (pilih) {
      case '1': // Operasi penjumlahan
        print('Hasil: ${a + b}');
        break;
      case '2':
        print('Hasil: ${a - b}');
        break;
      case '3':
        print('Hasil: ${a * b}');
        break;
      case '4':
        if (b == 0) {
          print('Error: Tidak bisa membagi dengan nol.');
        } else {
          print('Hasil: ${a / b}');
        }
        break;
      default: // Jika pilihan tidak sesuai menu
        print('Pilihan tidak dikenal.');
    }
  }
}
