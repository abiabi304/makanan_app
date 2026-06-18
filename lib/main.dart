import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ================= APP =================

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Makanan Nusantara",
      theme: ThemeData(
        primarySwatch: Colors.orange,
      ),
      home: const HomePage(),
    );
  }
}

// ================= HOME PAGE =================

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> makanan = [
      {
        "nama": "Nasi Goreng",
        "gambar": "assets/images/nasi_goreng.jpg",
        "deskripsi": "Nasi goreng khas Indonesia dengan cita rasa gurih."
      },
      {
        "nama": "Rendang",
        "gambar": "assets/images/rendang.jpg",
        "deskripsi": "Masakan daging khas Padang yang mendunia."
      },
      {
        "nama": "Sate Ayam",
        "gambar": "assets/images/sate.jpg",
        "deskripsi": "Ayam bakar tusuk dengan saus kacang."
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Makanan"),
      ),
      body: ListView.builder(
        itemCount: makanan.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.all(10),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Image.asset(
                  makanan[index]["gambar"]!,
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        makanan[index]["nama"]!,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        makanan[index]["deskripsi"]!,
                      ),

                      const SizedBox(height: 10),

                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DetailPage(
                                nama: makanan[index]["nama"]!,
                                gambar: makanan[index]["gambar"]!,
                                deskripsi:
                                    makanan[index]["deskripsi"]!,
                              ),
                            ),
                          );
                        },
                        child: const Text("Lihat Detail"),
                      )
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}

// ================= DETAIL PAGE =================

class DetailPage extends StatelessWidget {
  final String nama;
  final String gambar;
  final String deskripsi;

  const DetailPage({
    super.key,
    required this.nama,
    required this.gambar,
    required this.deskripsi,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(nama),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.asset(
              gambar,
              height: 220,
            ),

            const SizedBox(height: 20),

            Text(
              nama,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              deskripsi,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FormPage(
                      namaMakanan: nama,
                    ),
                  ),
                );
              },
              child: const Text("Pesan Sekarang"),
            )
          ],
        ),
      ),
    );
  }
}

// ================= FORM PAGE =================

class FormPage extends StatefulWidget {
  final String namaMakanan;

  const FormPage({
    super.key,
    required this.namaMakanan,
  });

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final TextEditingController namaController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Form Pemesanan"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              "Pesan ${widget.namaMakanan}",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: namaController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Nama Pemesan",
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "Pesanan ${widget.namaMakanan} atas nama ${namaController.text} berhasil dikirim!",
                    ),
                  ),
                );
              },
              child: const Text("Kirim Pesanan"),
            )
          ],
        ),
      ),
    );
  }
}