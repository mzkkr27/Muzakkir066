import 'dart:convert';
import 'package:http/http.dart' as http;
import 'surat.dart';

class ApiService {

  Future<List<Surat>> fetchSurat() async {
    final response = await http.get(
      Uri.parse('https://api.alquran.cloud/v1/surah'),
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      List data = json['data'];

      return data.map<Surat>((e) => Surat(
        nomor: e['number'],
        nama: e['name'],
        latin: e['englishName'],
        jumlahAyat: e['numberOfAyahs'],
        tempatTurun: e['revelationType'], // 🔥 penting
      )).toList();

    } else {
      throw Exception('Gagal load surat');
    }
  }

  Future<Map<String, dynamic>> fetchAyat(int nomorSurat) async {
    final arabRes = await http.get(
      Uri.parse('https://api.alquran.cloud/v1/surah/$nomorSurat/ar.alafasy'),
    );

    final indoRes = await http.get(
      Uri.parse('https://api.alquran.cloud/v1/surah/$nomorSurat/id.indonesian'),
    );

    if (arabRes.statusCode == 200 && indoRes.statusCode == 200) {
      final arabJson = jsonDecode(arabRes.body);
      final indoJson = jsonDecode(indoRes.body);

      return {
        "arab": arabJson['data']['ayahs'],
        "indo": indoJson['data']['ayahs'],
      };
    } else {
      throw Exception('Gagal load ayat');
    }
  }
}