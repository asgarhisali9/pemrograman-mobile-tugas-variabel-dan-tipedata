import 'dart:io';
void main(List<String> args) {
  stdout.write("Masukkan Nama: ");
  String? nama = stdin.readLineSync();

  stdout.write("Jam kerja per minggu: ");
  int jamKerja = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

  stdout.write("Upah per jam (Rp): ");
  double upahPerJam = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;

  stdout.write("Status karyawan (tetap/kontrak): ");
  String statusInput = stdin.readLineSync()?.toLowerCase() ?? '';
  bool statusTetap = statusInput == 'tetap';

  double gajiKotor = jamKerja * upahPerJam;

  double pajak = statusTetap ? 0.10 : 0.05;
  double gajiBersih = gajiKotor * (1 - pajak);

  print("\nStatus karyawan: ${statusTetap ? 'Tetap' : 'Kontrak'}");
  print("Dikenakan pajak: ${pajak * 100}%");

  print("\n--- Slip Gaji ---");
  print("Nama: $nama");
  print("Jam Kerja per Minggu: $jamKerja");
  print("Upah per Jam: Rp${upahPerJam.toStringAsFixed(2)}");
  print("Status Karyawan: ${statusTetap ? 'Tetap' : 'Kontrak'}");
  print("Gaji Kotor: Rp${gajiKotor.toStringAsFixed(2)}");
  print("Gaji Bersih (setelah pajak): Rp${gajiBersih.toStringAsFixed(2)}");
}
