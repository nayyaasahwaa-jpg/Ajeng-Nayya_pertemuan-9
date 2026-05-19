import 'package:flutter/material.dart';

class P3Page extends StatefulWidget {
  const P3Page({super.key});

  @override
  State<P3Page> createState() => _P3PageState();
}

class _P3PageState extends State<P3Page> {

  // controller input
  TextEditingController kodeController = TextEditingController();
  TextEditingController namaController = TextEditingController();
  TextEditingController hargaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Form Produk"),
        backgroundColor: Colors.orange,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // kode produk
            TextField(
              controller: kodeController,
              decoration: const InputDecoration(
                labelText: "Kode Produk",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            // nama produk
            TextField(
              controller: namaController,
              decoration: const InputDecoration(
                labelText: "Nama Produk",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            // harga produk
            TextField(
              controller: hargaController,
              decoration: const InputDecoration(
                labelText: "Harga Produk",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailProdukPage(
                      kode: kodeController.text,
                      nama: namaController.text,
                      harga: hargaController.text,
                    ),
                  ),
                );

              },
              child: const Text("Simpan"),
            )
          ],
        ),
      ),
    );
  }
}

class DetailProdukPage extends StatelessWidget {

  final String kode;
  final String nama;
  final String harga;

  const DetailProdukPage({
    super.key,
    required this.kode,
    required this.nama,
    required this.harga,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Produk"),
        backgroundColor: Colors.orange,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              "Kode Produk : $kode",
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 10),

            Text(
              "Nama Produk : $nama",
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 10),

            Text(
              "Harga : $harga",
              style: const TextStyle(fontSize: 18),
            ),

          ],
        ),
      ),
    );
  }
}