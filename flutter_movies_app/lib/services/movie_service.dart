import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/movie_model.dart';

class MovieService {
  static const String _baseUrl = 'https://www.omdbapi.com/';
  final String _apiKey = dotenv.env['OMDB_API_KEY'] ?? '';



  //ese future es en plan esto no está disponible ahora mismo, va a completarse después
  //es el tipo que envuelve cualquier operación asíncrona en Dart (como una petición de red). async/await
  //Otra cosita en vez de usar el código HTTP para indicar error (como haría la otra API), 
  //OMDb devuelve 200 OK igual y mete un campo Response: "False" dentro del JSON cuando no hay resultados. 
  //Por eso hay que pillarlo aparte del statusCode
  Future<List<Movie>> searchMovies(String query) async {
    final url = Uri.parse('$_baseUrl?apikey=$_apiKey&s=$query');
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Error de red: ${response.statusCode}');
    }

    final data = jsonDecode(response.body);

    if (data['Response'] == 'False') {
      throw Exception(data['Error'] ?? 'No se encontraron resultados');
    }

    final List results = data['Search'];
    return results.map((json) => Movie.fromJson(json)).toList();
  }

  Future<Movie> getMovieDetail(String imdbID) async {
    final url = Uri.parse('$_baseUrl?apikey=$_apiKey&i=$imdbID&plot=full');
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Error de red: ${response.statusCode}');
    }

    final data = jsonDecode(response.body);

    if (data['Response'] == 'False') {
      throw Exception(data['Error'] ?? 'Película no encontrada');
    }

    return Movie.fromJson(data);
  }
  //searchMovies vs getMovieDetail OMDb trata como endpoints distintos: s= para búsqueda 
  //(te da resultados resumidos, sin Plot ni imdbRating completos) 
  //y i= para el detalle completo de una película puntual.
}