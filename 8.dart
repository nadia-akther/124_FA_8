import 'package:flutter/material.dart';

void main() {
  runApp(const DigitalIDCardApp());
}

class DigitalIDCardApp extends StatelessWidget {
  const DigitalIDCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: IDCardScreen(),
    );
  }
}

class IDCardScreen extends StatelessWidget {
  const IDCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF1F6),
      appBar: AppBar(
        backgroundColor: const Color(0xFF5D798B),
        title: const Text('Digital ID Card'),
        centerTitle: true,
      ),
      body: Center(
        child: Card(
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                    radius: 36,
                    backgroundImage: NetworkImage(
                      'https://avatar.iran.liara.run/public',
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Nadia Akther Rima',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Batch: 61rd, Department of CSE',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
                const Divider(height: 30, thickness: 1),
                infoRow(Icons.perm_identity, 'ID: 0182310012101124'),
                const SizedBox(height: 10),
                infoRow(Icons.email_outlined, 'Email: nadia@gmail.com'),
                const SizedBox(height: 10),
                infoRow(Icons.phone_android, 'Phone: +8801600000000'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget infoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey, size: 20),
        const SizedBox(width: 10),
        Flexible(
          child: Text(
            text,
            style: const TextStyle(fontSize: 14),
          ),
        ),
      ],
    );
  }
}
