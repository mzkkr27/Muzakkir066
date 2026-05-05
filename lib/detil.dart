import 'package:flutter/material.dart';
import 'api_service.dart';
import 'surat.dart';

class DetailPage extends StatefulWidget {
  final Surat surat;

  const DetailPage({super.key, required this.surat});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late Future<Map<String, dynamic>> futureAyat;

  @override
  void initState() {
    super.initState();
    futureAyat = ApiService().fetchAyat(widget.surat.nomor);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.surat.nama),
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: futureAyat,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Gagal load ayat 😢"));
          }

          final arabList = snapshot.data!['arab'];
          final indoList = snapshot.data!['indo'];

          return ListView.builder(
            itemCount: arabList.length,
            itemBuilder: (context, index) {
              final arab = arabList[index];
              final indo = indoList[index];

              return Card(
                margin: const EdgeInsets.all(10),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      // ARAB
                      Text(
                        arab['text'],
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      // TERJEMAHAN
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "${indo['numberInSurah']}. ${indo['text']}",
                        ),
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