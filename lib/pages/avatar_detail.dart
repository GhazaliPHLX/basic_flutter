import 'package:basic_flutter/models/mahasiswa_model.dart';
import 'package:flutter/material.dart';

class AvatarPage extends StatelessWidget {
  const AvatarPage({super.key});

  @override
  Widget build(BuildContext context) {
    final mahasiswa = ModalRoute.of(context)!.settings.arguments as Mahasiswa;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          mahasiswa.nama,
          style: TextStyle(fontWeight: FontWeight.w500, color: Colors.white),
        ),
        backgroundColor: Colors.blue[800],
      ),
      backgroundColor: Colors.grey[900],
      body: Center(
        child: Icon(Icons.account_circle, size: 384, color: Colors.grey[400]),
      ),
    );
  }
}
