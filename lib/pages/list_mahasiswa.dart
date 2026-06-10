import 'package:basic_flutter/models/mahasiswa_model.dart';
import 'package:flutter/material.dart';

class ListMahasiswaPage extends StatefulWidget {
  const ListMahasiswaPage({super.key});

  @override
  State<ListMahasiswaPage> createState() => _ListMahasiswaPageState();
}

class _ListMahasiswaPageState extends State<ListMahasiswaPage> {
  final List<Mahasiswa> listMahasiswa = [
    Mahasiswa(
      nim: '9012304',
      nama: 'Caribert Alberich',
      semester: '5',
      prodi: 'Teknik Kimia',
      ipk: "3.76/4.00",
    ),
    Mahasiswa(
      nim: '9012305',
      nama: 'Clothar Alberich',
      semester: '3',
      prodi: 'Informatika',
      ipk: "3.89/4.00",
    ),
    Mahasiswa(
      nim: '9012306',
      nama: 'Teddy Wijaya',
      semester: '7',
      prodi: 'Sistem Informasi',
      ipk: "3.54/4.00",
    ),
    Mahasiswa(
      nim: '9012307',
      nama: 'Rangga Tri',
      semester: '1',
      prodi: 'Teknik Elektro',
      ipk: "3.21/4.00",
    ),
    Mahasiswa(
      nim: '9012308',
      nama: 'Dadan',
      semester: '5',
      prodi: 'Teknik Industri',
      ipk: "3.67/4.00",
    ),
    Mahasiswa(
      nim: '9012309',
      nama: 'Muhammad Fikri',
      semester: '8',
      prodi: 'Manajemen',
      ipk: "3.45/4.00",
    ),
    Mahasiswa(
      nim: '9012310',
      nama: 'Clara Wijaya',
      semester: '4',
      prodi: 'Akuntansi',
      ipk: "3.92/4.00",
    ),
    Mahasiswa(
      nim: '9012311',
      nama: 'Dimas Nugroho',
      semester: '6',
      prodi: 'Teknik Mesin',
      ipk: "3.38/4.00",
    ),
    Mahasiswa(
      nim: '9012312',
      nama: 'Livia Anggraini',
      semester: '2',
      prodi: 'Ilmu Komunikasi',
      ipk: "3.81/4.00",
    ),
    Mahasiswa(
      nim: '9012313',
      nama: 'Axl Bageo',
      semester: '7',
      prodi: 'Teknik Sipil',
      ipk: "3.59/4.00",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[700],
        title: const Text(
          'List Mahasiswa',
          style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
        ),
      ),
      body: ListView.builder(
        itemCount: listMahasiswa.length,
        itemBuilder: (context, index) {
          final mahasiswa = listMahasiswa[index];

          return ListTile(
            leading: const Icon(
              Icons.account_circle,
              color: Colors.blue,
              size: 40,
            ),
            title: Text(mahasiswa.nama.toUpperCase()),
            subtitle: Text(
              mahasiswa.nim,
              style: TextStyle(color: Colors.grey[600]),
            ),
            onTap: () {
              Navigator.pushNamed(
                context,
                '/detail-mahasiswa',
                arguments: mahasiswa,
              );
            },
          );
        },
      ),
    );
  }
}
