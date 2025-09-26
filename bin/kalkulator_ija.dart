

import 'dart:io';
double _readNumber(String label) {
while (true) {
stdout.write('$label: ');
final input = stdin.readLineSync();
if (input == null) continue;
final value = double.tryParse(input.trim());
if (value != null) return value;
print('Input tidak valid. Masukkan angka.');
}
}
void main() {
while (true) {
print('\n=== KALKULATOR SEDERHANA MILIK IJA DAN TIDAK BOLEH DI GANGGU GUGAT===');
print('1) Tambah');
print('2) Kurang');
print('3) Kali');
print('4) Bagi');
print('5) Keluar');
stdout.write('Pilih [1-5]: ');
final pilih = stdin.readLineSync()?.trim();
if (pilih == '5') {
print('SAYA AKAN KEMBALI KE KAMPUNG HALAMAN SAYA "SOLO"');
return;
}
final a = _readNumber('Masukkan angka pertama');
final b = _readNumber('Masukkan angka kedua');
switch (pilih) {
case '1':
double hasil_ayatra = penambahan_basis(a, b);
print('Hasil: $hasil_ayatra');
break;
case '2':
double hasil_ayatra = pengurangan_basis(a, b);
print('Hasil: $hasil_ayatra');
case '3':
double hasil_ayatra = perkalian_basis(a, b);
print('Hasil: $hasil_ayatra');
case '4':
double hasil_ayatra = pembagian_basis(a, b);
print('Hasil: $hasil_ayatra');
default:
print('Pilihan tidak dikenal.');
}
}
}

double penambahan_basis (double a, double b){
  return a + b;
}

double pengurangan_basis (double a, double b){
  return a - b;
}

double perkalian_basis (double a, double b){
  return a * b;
}

double pembagian_basis (double a, double b){
  return a / b;
}