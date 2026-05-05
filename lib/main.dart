import 'package:flutter/material.dart';
import 'api_service.dart';
import 'surat.dart';
import 'detil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quran App',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<Surat>> futureSurat;

  @override
  void initState() {
    super.initState();
    futureSurat = ApiService().fetchSurat();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
appBar: AppBar(
  elevation: 0,
  flexibleSpace: Container(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: [Color(0xFF0F9D58), Color(0xFF1DB954)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
  ),
  title: Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: const [
      Icon(Icons.menu_book_rounded, color: Colors.white),
      SizedBox(width: 8),
      Text(
        "Daftar Surat",
        style: TextStyle(
          fontWeight: FontWeight.bold,
          letterSpacing: 1,
        ),
      ),
    ],
  ),
  centerTitle: true,
),
      body: FutureBuilder<List<Surat>>(
        future: futureSurat,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          final data = snapshot.data ?? [];

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final surat = data[index];

              // 🔥 gambar beda format
              final imagePath = surat.tempatTurun == "Meccan"
                  ? "assets/makkah.png"
                  : "assets/madina.png";

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailPage(surat: surat),
                      ),
                    );
                  },

                  // 🔵 nomor surat
                  leading: CircleAvatar(
                    backgroundColor: Colors.teal,
                    child: Text(
                      surat.nomor.toString(),
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),

                  // 📖 nama surat
                  title: Text(
                    surat.nama,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),

                  subtitle: Text(surat.latin),

                  // 🔥 IKON GAMBAR DI UJUNG (TRAILING)
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        imagePath,
                        width: 28,
                        height: 28,
                        fit: BoxFit.cover,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "${surat.jumlahAyat} Ayat",
                        style: const TextStyle(fontSize: 11),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}