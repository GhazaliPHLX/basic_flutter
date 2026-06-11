import 'package:basic_flutter/models/mahasiswa_model.dart';
import 'package:flutter/material.dart';

class DetailMahasiswaPage extends StatefulWidget {
  const DetailMahasiswaPage({super.key});

  @override
  State<DetailMahasiswaPage> createState() => _DetailMahasiswaPageState();
}

class _DetailMahasiswaPageState extends State<DetailMahasiswaPage> {
  @override
  Widget build(BuildContext context) {
    final mahasiswa = ModalRoute.of(context)!.settings.arguments as Mahasiswa;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[700],
        title: Text(
          'Detail Mahasiswa',
          style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .start,
          crossAxisAlignment: .center,
          children: [
            Row(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacementNamed(
                      context,
                      '/avatar',
                      arguments: mahasiswa,
                    );
                  },
                  child: Icon(
                    Icons.account_circle,
                    color: Colors.blue,
                    size: 120,
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      mahasiswa.nama,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 24,
                      ),
                    ),
                    // const SizedBox(height: 4),
                    Text(
                      mahasiswa.nim,
                      style: TextStyle(color: Colors.grey[900], fontSize: 16),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      mahasiswa.prodi,
                      style: TextStyle(color: Colors.grey[700], fontSize: 16),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
