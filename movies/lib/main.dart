import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.pink,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      ),
      home: const ExploreScreen(),
    );
  }
}

class Movie {
  final String title;
  final String imageUrl;
  final String year;
  final String type;
  final String duration;
  final String director;
  final double rating;
  final String plotSummary;
  final List<String> genres;
  final List<CastMember> cast;

  Movie({
    required this.title,
    required this.imageUrl,
    required this.year,
    required this.type,
    required this.duration,
    required this.director,
    required this.rating,
    required this.plotSummary,
    required this.genres,
    required this.cast,
  });
}

class CastMember {
  final String name;
  final String imageUrl;

  CastMember({required this.name, required this.imageUrl});
}

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({Key? key}) : super(key: key);

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  int selectedDay = 16;

  final List<Movie> topMovies = [
    Movie(
      title: 'The Irishman',
      imageUrl: 'assets/movie1.jpg',
      year: '2019',
      type: 'Drama',
      duration: '3h 29min',
      director: 'Martin Scorsese',
      rating: 4.5,
      plotSummary:
          'An epic saga of organized crime in post-war America told through the eyes of World War II veteran Frank Sheeran.',
      genres: ['Drama', 'Crime', 'Biography'],
      cast: [
        CastMember(name: 'Robert De Niro', imageUrl: 'assets/movie1.jpg'),
        CastMember(name: 'Al Pacino', imageUrl: 'assets/movie1.jpg'),
        CastMember(name: 'Joe Pesci', imageUrl: 'assets/movie1.jpg'),
      ],
    ),
    Movie(
      title: 'HER',
      imageUrl: 'assets/her.jpg',
      year: '2013',
      type: 'Drama',
      duration: '2h 6min',
      director: 'Spike Jonze',
      rating: 4.0,
      plotSummary:
          'In a near future, a lonely writer develops an unlikely relationship with an operating system designed to meet his every need.',
      genres: ['Drama', 'Romance', 'Sci-Fi'],
      cast: [
        CastMember(name: 'Joaquin Phoenix', imageUrl: 'assets/movie1.jpg'),
        CastMember(name: 'Spike Jonze', imageUrl: 'assets/movie1.jpg'),
        CastMember(name: 'Scarlett Johansson', imageUrl: 'assets/movie1.jpg'),
        CastMember(name: 'Rooney Mara', imageUrl: 'assets/movie1.jpg'),
      ],
    ),
    Movie(
      title: 'Inception',
      imageUrl: 'assets/movie1.jpg',
      year: '2010',
      type: 'Sci-Fi',
      duration: '2h 28min',
      director: 'Christopher Nolan',
      rating: 4.8,
      plotSummary:
          'A thief who steals corporate secrets through the use of dream-sharing technology is given the inverse task of planting an idea.',
      genres: ['Sci-Fi', 'Action', 'Thriller'],
      cast: [
        CastMember(name: 'Leonardo DiCaprio', imageUrl: 'assets/movie1.jpg'),
        CastMember(name: 'Joseph Gordon-Levitt', imageUrl: 'assets/movie1.jpg'),
        CastMember(name: 'Elliot Page', imageUrl: 'assets/movie1.jpg'),
      ],
    ),
  ];

  final List<Movie> trendingSeries = [
    Movie(
      title: 'Stranger Things',
      imageUrl: 'assets/movie1.jpg',
      year: '2016',
      type: 'Series',
      duration: '51min',
      director: 'The Duffer Brothers',
      rating: 4.7,
      plotSummary:
          'When a young boy disappears, his mother, a police chief and his friends must confront terrifying supernatural forces.',
      genres: ['Drama', 'Fantasy', 'Horror'],
      cast: [
        CastMember(name: 'Millie Bobby Brown', imageUrl: 'assets/movie1.jpg'),
        CastMember(name: 'Finn Wolfhard', imageUrl: 'assets/movie1.jpg'),
        CastMember(name: 'Winona Ryder', imageUrl: 'assets/movie1.jpg'),
      ],
    ),
    Movie(
      title: 'The Crown',
      imageUrl: 'assets/movie1.jpg',
      year: '2016',
      type: 'Series',
      duration: '58min',
      director: 'Peter Morgan',
      rating: 4.5,
      plotSummary:
          'Follows the political rivalries and romance of Queen Elizabeth II\'s reign and the events that shaped the second half of the 20th century.',
      genres: ['Drama', 'History', 'Biography'],
      cast: [
        CastMember(name: 'Claire Foy', imageUrl: 'assets/movie1.jpg'),
        CastMember(name: 'Olivia Colman', imageUrl: 'assets/movie1.jpg'),
        CastMember(name: 'Imelda Staunton', imageUrl: 'assets/movie1.jpg'),
      ],
    ),
  ];

  final List<String> trailers = [
    'assets/movie1.jpg',
    'assets/movie1.jpg',
    'assets/movie1.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Row(
                    children: [
                      Text(
                        'Search',
                        style: TextStyle(color: Colors.grey[400], fontSize: 16),
                      ),
                      const Spacer(),
                      Icon(Icons.search, color: Colors.pink[400]),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                const Text(
                  'Explore',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w300,
                    color: Colors.black87,
                  ),
                ),
                const Text(
                  'Top Movies',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D3E50),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 80,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 7,
                    itemBuilder: (context, index) {
                      final day = 15 + index;
                      final dayNames = [
                        'Th',
                        'Fri',
                        'Sat',
                        'Sun',
                        'Mon',
                        'Tue',
                        'Wed',
                      ];
                      final isSelected = day == selectedDay;

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedDay = day;
                          });
                        },
                        child: Container(
                          margin: const EdgeInsets.only(right: 12),
                          width: 70,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFFE91E63)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                dayNames[index],
                                style: TextStyle(
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.grey,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '$day',
                                style: TextStyle(
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.grey,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 25),
                SizedBox(
                  height: 280,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: topMovies.length,
                    itemBuilder: (context, index) {
                      return MovieCard(movie: topMovies[index]);
                    },
                  ),
                ),
                const SizedBox(height: 30),
                const Text(
                  'Trailers',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D3E50),
                  ),
                ),
                const SizedBox(height: 15),
                SizedBox(
                  height: 120,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: trailers.length,
                    itemBuilder: (context, index) {
                      return Container(
                        margin: const EdgeInsets.only(right: 15),
                        width: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          image: DecorationImage(
                            image: AssetImage(trailers[index]),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.play_circle_outline,
                            size: 50,
                            color: Colors.white,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 30),
                const Text(
                  'Trending Series',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D3E50),
                  ),
                ),
                const SizedBox(height: 15),
                SizedBox(
                  height: 280,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: trendingSeries.length,
                    itemBuilder: (context, index) {
                      return MovieCard(movie: trendingSeries[index]);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MovieCard extends StatelessWidget {
  final Movie movie;

  const MovieCard({Key? key, required this.movie}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MovieDetailScreen(movie: movie),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(right: 15),
        width: 160,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(
            image: AssetImage(movie.imageUrl),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}

class MovieDetailScreen extends StatelessWidget {
  final Movie movie;

  const MovieDetailScreen({Key? key, required this.movie}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.pink[100]!, Colors.pink[50]!, Colors.white],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Stack(
                  children: [
                    Container(
                      height: 450,
                      width: double.infinity,
                      margin: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        image: DecorationImage(
                          image: AssetImage(movie.imageUrl),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 30,
                      left: 30,
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.pink[400],
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 2,
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              movie.title.toUpperCase(),
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF2D3E50),
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.amber,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              'IMDb',
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: List.generate(5, (index) {
                          return Icon(
                            index < movie.rating.floor()
                                ? Icons.star
                                : Icons.star_border,
                            color: Colors.amber,
                            size: 20,
                          );
                        }),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildInfoColumn('Year', movie.year),
                            _buildInfoColumn('Type', movie.type),
                            _buildInfoColumn('Hour', movie.duration),
                            _buildInfoColumn('Director', movie.director),
                          ],
                        ),
                      ),
                      const SizedBox(height: 25),
                      const Text(
                        'Plot Summary',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2D3E50),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        movie.plotSummary,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Wrap(
                        spacing: 10,
                        children: movie.genres.map((genre) {
                          return Chip(
                            label: Text(genre),
                            backgroundColor: Colors.grey[200],
                            labelStyle: TextStyle(color: Colors.grey[700]),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 25),
                      const Text(
                        'Cast',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2D3E50),
                        ),
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        height: 120,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: movie.cast.length,
                          itemBuilder: (context, index) {
                            final castMember = movie.cast[index];
                            return Container(
                              margin: const EdgeInsets.only(right: 15),
                              child: Column(
                                children: [
                                  Container(
                                    width: 70,
                                    height: 70,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      image: DecorationImage(
                                        image: AssetImage(castMember.imageUrl),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  SizedBox(
                                    width: 70,
                                    child: Text(
                                      castMember.name,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: Colors.grey[700],
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoColumn(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2D3E50),
          ),
        ),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
      ],
    );
  }
}
