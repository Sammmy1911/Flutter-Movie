import 'package:flutter/material.dart';
import '../models/movie_model.dart';
import '../screens/movie_detail_screen.dart';

class MovieCard extends StatelessWidget {
  final Movie movie; // Recibe la película que va a mostrar

  const MovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    // GestureDetector nos permite detectar clics para cuando se vaya a ver los detalles de cada peli
    return GestureDetector(
      onTap: () {
        // Navigator.push empuja una nueva pantalla encima de la actual
        Navigator.push(
          context,
          MaterialPageRoute(
            // Le pasamos la película a la nueva pantalla
            builder: (context) => MovieDetailScreen(movie: movie),
          ),
        );
      },
      child: Card(
        elevation: 4, // como el boxshadown e css
        clipBehavior: Clip.antiAlias, // hace que las esquinas redondeadas recorten la imagen
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Expanded hace que la imagen ocupe todo el espacio disponible
            Expanded(
              child: Image.network(
                movie.poster, 
                fit: BoxFit.cover, // Para que la imagen cubra todo el espacio sin deformarse
                // Si la imagen de OMDb es "N/A", mostramos un ícono de error
                errorBuilder: (context, error, stackTrace) => 
                    const Icon(Icons.broken_image, size: 50, color: Colors.grey),
              ),
            ),
            // Título y año de la película
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                    maxLines: 1, // Para que títulos largos no rompan el diseño
                    overflow: TextOverflow.ellipsis, // Pone "..." si es muy largo
                  ),
                  const SizedBox(height: 4),
                  Text(
                    movie.year,
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}