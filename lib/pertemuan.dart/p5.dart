import 'package:flutter/material.dart';

class ListViewPage extends StatelessWidget {
  final List<Map<String, dynamic>> materiList = [
    {
      'judul': 'Pertemuan 1',
      'materi': 'Instalasi Flutter'
    },
    {
      'judul': 'Pertemuan 2',
      'materi':
          'Menampilkan text Hello World, membuat kolom dan baris'
    },
    {
      'judul': 'Pertemuan 3',
      'materi':
          'Membuat form produk dan detail produk'
    },
    {
      'judul': 'Pertemuan 4',
      'materi':
          'Membuat alert dialog dan toast'
    },
    {
      'judul': 'Pertemuan 5',
      'materi':
          'Membuat ListView'
    },
    {
      'judul': 'Pertemuan 6',
      'materi':
          'Membuat form checkbox'
    },
    {
      'judul': 'Pertemuan 7',
      'materi':
          'Membuat form radiobutton'
    },
  ];

  ListViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        backgroundColor: Colors.teal,
        centerTitle: true,
        title: const Text(
          "Pertemuan 5 - ListView",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
      ),

      body: ListView.builder(
        itemCount: materiList.length,
        padding: const EdgeInsets.all(16),

        itemBuilder: (context, index) {

          final materi = materiList[index];

          return Card(
            elevation: 4,
            margin: const EdgeInsets.only(bottom: 12),

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),

            child: ListTile(
              contentPadding: const EdgeInsets.all(16),

              leading: CircleAvatar(
                backgroundColor: Colors.teal.shade100,

                child: Text(
                  "${index + 1}",
                  style: TextStyle(
                    color: Colors.teal.shade700,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              title: Text(
                materi['judul'],
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  materi['materi'],
                ),
              ),

              trailing: Icon(
                Icons.arrow_forward_ios,
                color: Colors.teal.shade400,
              ),

              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),

                    title: Text(materi['judul']),

                    content: Text(
                      materi['materi'],
                    ),

                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text("Tutup"),
                      )
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}