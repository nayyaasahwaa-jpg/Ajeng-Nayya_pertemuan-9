import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class CheckboxPage extends StatefulWidget {
  const CheckboxPage({super.key});

  @override
  State<CheckboxPage> createState() => _CheckboxPageState();
}

class _CheckboxPageState extends State<CheckboxPage> {
  final TextEditingController namaController = TextEditingController();
  final TextEditingController nimController = TextEditingController();
  final TextEditingController kelasController = TextEditingController();

  bool setuju = false;

  Map<String, bool> hobbies = {
    "Membaca": false,
    "Olahraga": false,
    "Musik": false,
    "Game": false,
    "Traveling": false,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),

      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Form Checkbox",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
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

            // CARD FORM
            Container(
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  )
                ],
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Text(
                    "Data Mahasiswa",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // NAMA
                  TextField(
                    controller: namaController,
                    decoration: InputDecoration(
                      labelText: "Nama",
                      prefixIcon: const Icon(Icons.person),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // NIM
                  TextField(
                    controller: nimController,
                    keyboardType: TextInputType.number,

                    decoration: InputDecoration(
                      labelText: "NIM",
                      prefixIcon: const Icon(Icons.numbers),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // KELAS
                  TextField(
                    controller: kelasController,

                    decoration: InputDecoration(
                      labelText: "Kelas",
                      prefixIcon: const Icon(Icons.class_),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    "Pilih Hobi",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // CHECKBOX HOBI
                  ...hobbies.keys.map(
                    (hobi) {
                      return CheckboxListTile(
                        activeColor: Colors.blueAccent,
                        title: Text(hobi),
                        value: hobbies[hobi],

                        onChanged: (value) {
                          setState(() {
                            hobbies[hobi] = value!;
                          });
                        },
                      );
                    },
                  ).toList(),

                  const Divider(height: 30),

                  // SETUJU
                  CheckboxListTile(
                    activeColor: Colors.green,
                    value: setuju,

                    title: const Text(
                      "Saya menyetujui syarat dan ketentuan",
                    ),

                    onChanged: (value) {
                      setState(() {
                        setuju = value!;
                      });
                    },
                  ),

                  const SizedBox(height: 20),

                  // BUTTON
                  SizedBox(
                    width: double.infinity,

                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),

                      onPressed: () {

                        List<String> selectedHobi = [];

                        hobbies.forEach((key, value) {
                          if (value) {
                            selectedHobi.add(key);
                          }
                        });

                        if (namaController.text.isEmpty ||
                            nimController.text.isEmpty ||
                            kelasController.text.isEmpty ||
                            selectedHobi.isEmpty ||
                            !setuju) {

                          Fluttertoast.showToast(
                            msg: "Data belum lengkap",
                            gravity: ToastGravity.BOTTOM,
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
                                  "Data Berhasil Disimpan",
                                ),

                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [

                                    Text(
                                        "Nama : ${namaController.text}"),

                                    Text(
                                        "NIM : ${nimController.text}"),

                                    Text(
                                        "Kelas : ${kelasController.text}"),

                                    Text(
                                        "Hobi : ${selectedHobi.join(", ")}"),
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
                        "SIMPAN",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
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