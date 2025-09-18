import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:myapp/src/features/apod/domain/apod.dart';
import 'package:myapp/src/features/apod/domain/i_apod_service.dart';

class NasaService implements IApodService {
  final String _apiKey = 'DEMO_KEY';
  final String _baseUrl = 'https://api.nasa.gov/planetary/apod';

  @override
  Future<Apod> getApod({String? date}) async {
    String url = 'https://cors-anywhere.herokuapp.com/$_baseUrl?api_key=$_apiKey';
    if (date != null) {
      url += '&date=$date';
    }

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return Apod.fromJson(data);
      } else {
        throw Exception('Falha ao carregar APOD: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Erro de rede: $e');
    }
  }
}
