import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WorkshopPage(),
    );
  }
}

class WorkshopPage extends StatelessWidget {
  final List<Map<String, String>> workshops = [
    {
      "judul": "Workshop Flutter Dasar",
      "tanggal": "10 Mei 2026",
      "lokasi": "Lab Komputer A",
      "kuota": "30"
    },
    {
      "judul": "UI/UX Design",
      "tanggal": "12 Mei 2026",
      "lokasi": "Aula Kampus",
      "kuota": "50"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Workshop Kampus"),
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: ListView.builder(
          itemCount: workshops.length,
          itemBuilder: (context, index) {
            final data = workshops[index];

            return Card(
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data["judul"]!,
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    Text("Tanggal: ${data["tanggal"]}"),
                    Text("Lokasi: ${data["lokasi"]}"),
                    Text("Kuota: ${data["kuota"]}"),

                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  DaftarPage(workshop: data),
                            ),
                          );
                        },
                        child: Text("Daftar"),
                      ),
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class DaftarPage extends StatelessWidget {
  final Map<String, String> workshop;

  DaftarPage({required this.workshop});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Form Pendaftaran")),
      body: Center(
        child: Text("Halaman Daftar: ${workshop["judul"]}"),
      ),
    );
  }
}