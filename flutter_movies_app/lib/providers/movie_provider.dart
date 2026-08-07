import 'package:flutter/material.dart';
import '../models/movie_model.dart';
import '../services/movie_service.dart';

class MovieProvider extends ChangeNotifier { //es una clase de Flutter que sabe "avisar" 
//a quien esté escuchando cuando algo cambió. MovieProvider hereda esto
  final MovieService _movieService = MovieService();

  List<Movie> _movies = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Movie> get movies => _movies;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> searchMovies(String query) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners(); //es el método que dispara ese aviso. 
    //Cada vez que lo llamo, cualquier widget que esté "escuchando" este provider se reconstruye automáticamente
    // con los datos nuevos. Por eso lo llamamos dos veces: una al empezar (para mostrar el loading)...

    try {
      _movies = await _movieService.searchMovies(query);
    } catch (e) {
      _errorMessage = e.toString();
      _movies = [];
    } finally {
      _isLoading = false;
      notifyListeners(); //...y otra al terminar (para mostrar resultado o error).
    }
  }
}