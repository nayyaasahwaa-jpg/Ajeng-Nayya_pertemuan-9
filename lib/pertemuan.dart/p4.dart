import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class P4Page extends StatelessWidget {
  const P4Page({super.key});

  // fungsi alert dialog
  void showAlertDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Apakah kamu yakin?"),
          content: const Text("Apakah kamu ingin menghapus data"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("NO"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);

                Fluttertoast.showToast(
                  msg: "Data berhasil dihapus",
                  toastLength: Toast.LENGTH_SHORT,
                  gravity: ToastGravity.BOTTOM,
                );
              },
              child: const Text("YES"),
            ),
          ],
        );
      },
    );
  }

  // fungsi toast
  void showToast() {
    Fluttertoast.showToast(
      msg: "Ini Toast Flutter",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pertemuan 4"),
        backgroundColor: Colors.purple,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // tombol toast
            ElevatedButton(
              onPressed: showToast,
              child: const Text("Show Toast"),
            ),

            const SizedBox(height: 20),

            // tombol dialog
            ElevatedButton(
              onPressed: () {
                showAlertDialog(context);
              },
              child: const Text("Show Dialog"),
            ),
          ],
        ),
      ),
    );
  }
}