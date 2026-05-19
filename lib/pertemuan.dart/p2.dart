import 'package:flutter/material.dart';

class P2Page extends StatelessWidget {
  const P2Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pertemuan 2"),
        backgroundColor: Colors.green,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hello World
            const Text(
              "Hellow World !",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // Hello Guys
            const Text(
              "Hellow Guys !",
              style: TextStyle(
                fontSize: 20,
              ),
            ),

            const SizedBox(height: 30),

            // Kolom
            const Text(
              "Kolom",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text("1"),
                Text("2"),
                Text("3"),
              ],
            ),

            const SizedBox(height: 30),

            // Baris
            const Text(
              "Baris",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Row(
              children: const [
                Text("1   "),
                Text("2   "),
                Text("3"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}