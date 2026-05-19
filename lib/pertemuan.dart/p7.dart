import 'package:flutter/material.dart';

class RadiobuttonPage extends StatefulWidget {
  const RadiobuttonPage({super.key});

  @override
  State<RadiobuttonPage> createState() => _RadiobuttonPageState();
}

class _RadiobuttonPageState extends State<RadiobuttonPage> {

  final namaController = TextEditingController();
  final umurController = TextEditingController();

  String? selectedJurusan;
  String? selectedSemester;

  final List<String> jurusanList = [
    "Teknik Informatika",
    "Sistem Informasi",
    "Manajemen",
    "Akuntansi",
  ];

  final List<String> semesterList = [
    "Semester 1",
    "Semester 3",
    "Semester 5",
    "Semester 7",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),

      appBar: AppBar(
        backgroundColor: Colors.indigo,
        elevation: 0,
        centerTitle: true,

        title: const Text(
          "Form Radio Button",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(25),
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            // CARD
            Container(
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Center(
                    child: CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.indigo,
                      child: Icon(
                        Icons.school,
                        color: Colors.white,
                        size: 40,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Center(
                    child: Text(
                      "Form Data Mahasiswa",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // NAMA
                  TextField(
                    controller: namaController,

                    decoration: InputDecoration(
                      labelText: "Nama Mahasiswa",
                      prefixIcon: const Icon(Icons.person),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // UMUR
                  TextField(
                    controller: umurController,
                    keyboardType: TextInputType.number,

                    decoration: InputDecoration(
                      labelText: "Umur",
                      prefixIcon: const Icon(Icons.cake),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    "Pilih Jurusan",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // RADIO JURUSAN
                  ...jurusanList.map((jurusan) {
                    return RadioListTile(
                      activeColor: Colors.indigo,
                      title: Text(jurusan),
                      value: jurusan,
                      groupValue: selectedJurusan,

                      onChanged: (value) {
                        setState(() {
                          selectedJurusan = value.toString();
                        });
                      },
                    );
                  }).toList(),

                  const SizedBox(height: 20),

                  const Text(
                    "Pilih Semester",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // RADIO SEMESTER
                  ...semesterList.map((semester) {
                    return RadioListTile(
                      activeColor: Colors.indigo,
                      title: Text(semester),
                      value: semester,
                      groupValue: selectedSemester,

                      onChanged: (value) {
                        setState(() {
                          selectedSemester = value.toString();
                        });
                      },
                    );
                  }).toList(),

                  const SizedBox(height: 25),

                  // BUTTON
                  SizedBox(
                    width: double.infinity,

                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),

                      onPressed: () {

                        if (namaController.text.isEmpty ||
                            umurController.text.isEmpty ||
                            selectedJurusan == null ||
                            selectedSemester == null) {

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Data belum lengkap"),
                            ),
                          );

                        } else {

                          showDialog(
                            context: context,

                            builder: (context) {
                              return AlertDialog(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),

                                title: const Text(
                                  "Data Mahasiswa",
                                ),

                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [

                                    Text(
                                        "Nama : ${namaController.text}"),

                                    Text(
                                        "Umur : ${umurController.text}"),

                                    Text(
                                        "Jurusan : $selectedJurusan"),

                                    Text(
                                        "Semester : $selectedSemester"),
                                  ],
                                ),

                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: const Text("OK"),
                                  )
                                ],
                              );
                            },
                          );
                        }
                      },

                      child: const Text(
                        "SIMPAN DATA",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}