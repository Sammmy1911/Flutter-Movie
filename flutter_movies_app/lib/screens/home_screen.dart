import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// Asegúrate de que esta ruta coincida con donde tienes tu provider:
import '../providers/movie_provider.dart'; 
import '../widgets/movie_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // 1. Creamos el controlador que "escuchará" lo que escriba el usuario
  final TextEditingController _searchController = TextEditingController();

  // limpia el controlador cuando la pantalla se destruye
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Función que se ejecuta cuando el usuario le da a buscar
  void _searchMovies() {
    final query = _searchController.text.trim();
    if (query.isNotEmpty) {
      // Usamos el provider para llamar al método de buscar películas.
      // listen: false es importante porque estamos llamando a una función, no escuchando cambios visuales aquí.
      Provider.of<MovieProvider>(context, listen: false).searchMovies(query);
    }
  }

  @override
  Widget build(BuildContext context) {
    // 2. Aquí escuchamos los cambios visuales (loading, la lista de películas, etc)
    final movieProvider = Provider.of<MovieProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Buscador de Películas'),
      ),
      body: Column( // Usamos un Column para poner la barrita arriba y los resultados abajo
        children: [
          // --- BARRITA DE BUSQUEDA ---
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Buscar película (ej. Batman)...',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: _searchMovies, // Llamo a la función al presionar la lupa
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              // Llama a la función si el usuario presiona "Enter" en el teclado
              onSubmitted: (_) => _searchMovies(), 
            ),
          ),

          // --- ZONA DE RESULTADOS ---
          // Expanded hace que la lista tome todo el espacio sobrante de la pantalla
          Expanded(
            child: _buildBody(movieProvider),
          ),
        ],
      ),
    );
  }

  // Extraigo la lógica de lo que se muestra en el cuerpo a una función 
  // para mantener el método build limpio.
  Widget _buildBody(MovieProvider provider) {
    if (provider.isLoading) {
      // Si está cargando, mostramos un circulito
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.errorMessage != null) {
      // Si hay error (o no se encontró la peli), lo mostramos
      return Center(child: Text(provider.errorMessage!));
    }

    if (provider.movies.isEmpty) {
      // Estado inicial cuando no han buscado nada
      return const Center(child: Text('Busca una película para empezar'));
    }

    
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      // gridDelegate define cómo se distribuye la cuadrícula
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 200, // Cada tarjeta medirá máximo 200px de ancho
        childAspectRatio: 0.65, // Relación de aspecto (más alta que ancha para que quepa el póster)
        crossAxisSpacing: 16, // Espacio horizontal entre tarjetas
        mainAxisSpacing: 16, // Espacio vertical entre tarjetas
      ),
      itemCount: provider.movies.length,
      itemBuilder: (context, index) {
        final movie = provider.movies[index];
        return MovieCard(movie: movie); // aqui se usa el widget
      },
    );
  }
}