class Mahasiswa {
  String nama;
  int nim;
  String jurusan;

  Mahasiswa(this.nama, this.nim, this.jurusan);

  void tampilkanData() {
    print("Nama: $nama");
    print("NIM: $nim");
    print("Jurusan: $jurusan");
  }
}

void main() {
  var m1 = Mahasiswa("Budi", 12345, "SIKC");
  m1.tampilkanData();

  //c
  // Menambahkan objek m2
  print("\n--- Data Mahasiswa Kedua ---");
  var m2 = Mahasiswa("Andi", 67890, "TI");
  m2.tampilkanData();
}

//b
//Kelebihan Kode B (Menggunakan Constructor):
  //Lebih Efisien dan Ringkas: Constructor memungkinkan inisialisasi properti objek secara langsung saat objek dibuat dalam satu baris kode. Ini jauh lebih ringkas dibandingkan Kode A yang harus mengisi properti satu per satu setelah objek dibuat.
  //Menjamin Objek memiliki Nilai Awal: Dengan constructor, programmer dijamin bahwa objek memiliki nilai awal yang valid dan tidak ada properti yang terlewat.
  //Menciptakan Kode yang Lebih Rapi: Kode menjadi lebih terstruktur dan mudah dibaca.
//Kekurangan Kode A (Tanpa Constructor):
  //Rentan Kesalahan: Programmer bisa saja lupa untuk menginisialisasi salah satu properti, yang bisa menyebabkan null atau nilai tak terduga.
  //Lebih Panjang dan Bertele-tele: Kode untuk membuat dan mengisi objek menjadi lebih panjang dan kurang efisien.
  //Tidak Ideal untuk Objek yang Kompleks: Jika objek memiliki banyak properti, mengisi properti satu per satu akan sangat merepotkan dan tidak efisien.

//d
//Dalam aplikasi skala besar, Kode B (menggunakan constructor) jauh lebih efisien.
  //1.Konsistensi dan Keandalan: Constructor memastikan setiap objek yang dibuat memiliki nilai awal yang valid dan lengkap, mengurangi risiko bug.
  //2.Efisiensi Kode: Menghemat banyak baris kode, yang sangat penting saat membuat ribuan objek.
  //3.Kemudahan Pemeliharaan: Kode yang lebih ringkas dan terstruktur akan lebih mudah dibaca dan dikelola oleh tim pengembang