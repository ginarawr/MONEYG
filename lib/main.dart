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

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    const String appTitle = 'Gina Belajar Flutter';

    return Scaffold(
      appBar: AppBar(
        title: const Text(appTitle),
        backgroundColor: Colors.purpleAccent,
      ),
      // --- FITUR DRAWER (MENU SAMPING) ---
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.purpleAccent),
              child: Text(
                'Menu Cuan',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Beranda'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            const SizedBox(height: 20),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                Icon(Icons.favorite, color: Colors.pink, size: 24.0),
                Icon(Icons.audiotrack, color: Colors.green, size: 30.0),
                Icon(Icons.beach_access, color: Colors.blue, size: 36.0),
                Icon(Icons.face_2_rounded),
              ],
            ),
            const SizedBox(height: 20),
            const Text('Total Saldo'),
            Container(
              padding: const EdgeInsets.all(10),
              margin: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.purpleAccent,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                'Rp 100.000',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
            const Divider(),
            const Text(
              'Riwayat transaksi',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const ListTile(
              leading: Icon(Icons.shopping_cart, color: Colors.purpleAccent),
              title: Text('Beli Pulsa'),
              subtitle: Text('12 Oktober 2023'),
              trailing: Text(
                'Rp 10.000',
                style: TextStyle(color: Colors.red),
              ),
            ),
            const ListTile(
              leading: Icon(Icons.fastfood, color: Colors.orange),
              title: Text('Makan Siang'),
              subtitle: Text('13 Oktober 2023'),
              trailing: Text(
                'Rp 25.000',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        ),
      ),
      // --- NAVIGASI KE HALAMAN BARU ---
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 156, 138, 187),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const TambahTransaksiScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

// --- HALAMAN KEDUA ---
class TambahTransaksiScreen extends StatelessWidget {
  const TambahTransaksiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Catatan'),
        backgroundColor: Colors.purpleAccent,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Halaman Input Transaksi', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context), // Kembali
              child: const Text('Kembali ke Beranda'),
            ),
          ],
        ),
      ),
    );
  }
}