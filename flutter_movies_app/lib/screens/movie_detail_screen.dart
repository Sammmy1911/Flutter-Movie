import 'package:flutter/material.dart';
import '../models/movie_model.dart';
import '../services/movie_service.dart';

class MovieDetailScreen extends StatelessWidget {
  final Movie movie; 
  
  // Creamos una instancia del servicio para poder llamar a la API
  final MovieService _movieService = MovieService(); 

  MovieDetailScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(movie.title),
      ),
      // FutureBuilder "envuelve" la pantalla para manejar la petición asíncrona
      body: FutureBuilder<Movie>(
        // Le decimos QUÉ función asíncrona debe ejecutar (buscar detalle por ID)
        future: _movieService.getMovieDetail(movie.imdbID),
        
        // El builder se vuelve a ejecutar automáticamente según el estado de la petición
        builder: (context, snapshot) {
          // 1. Estado de Carga (mientras la API responde)
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } 
          
          // 2. Estado de Error (si falla el internet o la API)
          else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } 
          
          // 3. Estado de Éxito (cuando ya tenemos los datos completos)
          else if (snapshot.hasData) {
            // Guardamos la película con todos los detalles en una nueva variable
            final fullMovie = snapshot.data!;
            
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Image.network(
                    fullMovie.poster,
                    fit: BoxFit.cover,
                    height: 400,
                    errorBuilder: (context, error, stackTrace) => 
                        const Icon(Icons.broken_image, size: 100),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          fullMovie.title,
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        
                        // Mostramos el año y la calificación de IMDB si la tiene
                        Row(
                          children: [
                            Text(
                              fullMovie.year,
                              style: const TextStyle(fontSize: 18, color: Colors.grey),
                            ),
                            const SizedBox(width: 16),
                            const Icon(Icons.star, color: Colors.amber, size: 20),
                            const SizedBox(width: 4),
                            Text(
                              fullMovie.imdbRating ?? 'N/A', 
                              style: const TextStyle(fontSize: 18),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 24),
                        const Text(
                          'Sinopsis',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        // Mostramos la sinopsis completa
                        Text(
                          fullMovie.plot ?? 'Sinopsis no disponible.',
                          style: const TextStyle(fontSize: 16, height: 1.5), // height da espacio entre líneas
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }
          
          // Por si acaso, si no está cargando, ni tiene error, ni tiene datos (casi imposible que llegue aquí)
          return const Center(child: Text('No hay datos.'));
        },
      ),
    );
  }
}