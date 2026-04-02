import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gina Belajar Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.purple),
      home: const MyHomePage(), // Memanggil halaman utama
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

@override
  State<MyHomePage> createState() => _MyHomePageState();
}

   class _MyHomePageState extends State<MyHomePage> {
  // Di sini nanti tempat variabel saldo dan list transaksi (Hari 5 & 6)
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gina Belajar Flutter')),
      body: const Center(child: Text('Belum ada transaksi')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const TambahTransaksiScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

// --- HALAMAN TAMBAH (STATEFUL) ---
class TambahTransaksiScreen extends StatefulWidget {
  const TambahTransaksiScreen({super.key});

  @override
  State<TambahTransaksiScreen> createState() => _TambahTransaksiScreenState();
}

class _TambahTransaksiScreenState extends State<TambahTransaksiScreen> {
  // 1. Siapkan "Asisten" untuk mencatat input
  final TextEditingController namaController = TextEditingController();
  final TextEditingController nominalController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Catatan')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // 2. Input Nama
            TextField(
              controller: namaController,
              decoration: const InputDecoration(
                labelText: 'Nama Transaksi',
                hintText: 'Contoh: Beli Boba',
              ),
            ),
            const SizedBox(height: 15),
            // 3. Input Nominal (Hanya Angka)
            TextField(
              controller: nominalController,
              decoration: const InputDecoration(
                labelText: 'Nominal (Rp)',
                hintText: 'Contoh: 20000',
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 30),
            // 4. Tombol Simpan
            ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.purpleAccent, // Warna ungu cerah
    foregroundColor: Colors.white,        // Warna teks putih
    minimumSize: const Size.fromHeight(50), // Membuat tombol selebar layar
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12), // Sudutnya agak bulat (modern)
    ),
    elevation: 5, // Memberi efek bayangan agar terlihat "terangkat"
  ),
  onPressed: () {
    // Logika mengambil data dari TextField
    String nama = namaController.text;
    String harga = nominalController.text;

    if (nama.isNotEmpty && harga.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Berhasil menyimpan: $nama'),
          backgroundColor: Colors.green, // Warna hijau kalau sukses
        ),
      );
      namaController.clear();
    nominalController.clear();
      // Navigator.pop(context); // Buka ini kalau mau langsung balik setelah simpan
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Isi dulu semua kolomnya ya!'),
          backgroundColor: Colors.red, // Warna merah kalau kosong
        ),
      );
    }
  },
  child: const Text(
    'SIMPAN TRANSAKSI',
    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
  ),
),
          ],
        ),
      ),
    );
  }
}