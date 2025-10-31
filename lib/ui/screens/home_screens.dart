import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:fedrian_movie/ui/widgets/movie_list.dart';
import 'package:cached_network_image/cached_network_image.dart'; // 🧠 Tambahkan ini

class HomeScreens extends StatefulWidget {
  const HomeScreens({super.key});

  @override
  State<HomeScreens> createState() => _HomeScreensState();
}

class _HomeScreensState extends State<HomeScreens> {
  @override
  Widget build(BuildContext context) {
    final List<Widget> cards = [
      CachedNetworkImage(
        imageUrl:
            'https://www.themoviedb.org/t/p/w600_and_h900_bestv2/fWVSwgjpT2D78VUh6X8UBd2rorW.jpg',
        fit: BoxFit.cover,
        placeholder: (context, url) => const Center(
          child: CircularProgressIndicator(color: Colors.redAccent),
        ),
        errorWidget: (context, url, error) =>
            const Icon(Icons.error, color: Colors.red),
      ),
      CachedNetworkImage(
        imageUrl:
            'https://www.themoviedb.org/t/p/w600_and_h900_bestv2/8cdWjvZQUExUUTzyp4t6EDMubfO.jpg',
        fit: BoxFit.cover,
        placeholder: (context, url) => const Center(
          child: CircularProgressIndicator(color: Colors.redAccent),
        ),
        errorWidget: (context, url, error) =>
            const Icon(Icons.error, color: Colors.red),
      ),
      CachedNetworkImage(
        imageUrl:
            'https://www.themoviedb.org/t/p/w600_and_h900_bestv2/xdzLBZjCVSEsic7m7nJc4jNJZVW.jpg',
        fit: BoxFit.cover,
        placeholder: (context, url) => const Center(
          child: CircularProgressIndicator(color: Colors.redAccent),
        ),
        errorWidget: (context, url, error) =>
            const Icon(Icons.error, color: Colors.red),
      ),
    ];

    final List<String> trending = [
      'https://image.tmdb.org/t/p/w600_and_h900_bestv2/zDF7c1MGhWABZMyzsn3uiL2qURW.jpg',
      'https://image.tmdb.org/t/p/w600_and_h900_bestv2/AoGsDM02UVt0npBA8OvpDcZbaMi.jpg',
      'https://image.tmdb.org/t/p/w500/rCzpDGLbOoPwLjy3OAm5NUPOTrC.jpg',
      'https://image.tmdb.org/t/p/w500/fOy2Jurz9k6RnJnMUMRDAgBwru2.jpg',
    ];

    final List<String> popular = [
      'https://image.tmdb.org/t/p/w600_and_h900_bestv2/5u02bo70uzUFpEV9Pd0lFkLA9Es.jpg',
      'https://image.tmdb.org/t/p/w500/2vFuG6bWGyQUzYS9d69E5l85nIz.jpg',
      'https://image.tmdb.org/t/p/w600_and_h900_bestv2/qdr6Jx39KErvSeQFVREjxeEK4lk.jpg',
      'https://image.tmdb.org/t/p/w600_and_h900_bestv2/hIK5kEdFwOHnHTa06ntTVSfG9im.jpg',
    ];

    final List<String> topRated = [
      'https://image.tmdb.org/t/p/w500/wKiOkZTN9lUUUNZLmtnwubZYONg.jpg',
      'https://image.tmdb.org/t/p/w500/sv1xJUazXeYqALzczSZ3O6nkH75.jpg',
      'https://image.tmdb.org/t/p/w500/mqsPyyeDCBAghXyjbw4TfEYwljw.jpg',
      'https://image.tmdb.org/t/p/w500/hYZ4a0JvPETdfgJJ9ZzyFufq8KQ.jpg',
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Text(
                  'Fedrian',
                  style: TextStyle(
                    fontFamily: 'BebasNeue',
                    color: Color.fromARGB(255, 151, 0, 0),
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: SizedBox(
                    height: 350,
                    width: double.infinity,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: CardSwiper(
                        cardsCount: cards.length,
                        isLoop: true,
                        cardBuilder: (context, index, hOffset, vOffset) =>
                            cards[index],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              MovieList(title: 'Trending', images: trending),
              MovieList(title: 'Popular', images: popular),
              MovieList(title: 'Top Rated', images: topRated),
            ],
          ),
        ),
      ),
    );
  }
}
