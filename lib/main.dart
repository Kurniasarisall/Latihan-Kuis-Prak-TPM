import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MovieApp());
}

class MovieApp extends StatelessWidget {
  const MovieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daftar Film App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}

// ================== MODEL FILM ==================
class Film {
  final String judul;
  final String tahun;
  final String genre;
  final double rating;
  final String posterUrl; 
  final String sutradara;
  final String pemeran;
  final String sinopsis;
  final String wikiUrl;

  Film({
    required this.judul,
    required this.tahun,
    required this.genre,
    required this.rating,
    required this.posterUrl,
    required this.sutradara,
    required this.pemeran,
    required this.sinopsis,
    required this.wikiUrl,
  });
}

// Data dummy 
final List<Film> daftarFilm = [
  Film(
    judul: "Agak Laen",
    tahun: "2024",
    genre: "Komedi, Horor",
    rating: 8.2,
    posterUrl: 'assets/images/agak_laen.jpg',
    sutradara: "Muhadkly Acho",
    pemeran: "Bene Dion Rajagukguk, Oki Rengga, Indra Jegel, Boris Bokir",
    sinopsis:
        "Empat sahabat mengelola wahana rumah hantu yang ternyata jadi tempat kejadian misterius setelah seorang kakek meninggal karena ketakutan.",
    wikiUrl: "https://id.wikipedia.org/wiki/Agak_Laen",
  ),
  Film(
    judul: "Jumbo",
    tahun: "2025",
    genre: "Animasi, Keluarga",
    rating: 7.8,
    posterUrl: 'assets/images/jumbo.jpg',
    sutradara: "Ryan Adriandhy / Visinema Animation",
    pemeran: "(suara) berbagai pengisi suara",
    sinopsis:
        "Petualangan Don dengan teman-temannya untuk menyelamatkan Marry agar dapat tampil di sebuah Pentas",
    wikiUrl: "https://id.wikipedia.org/wiki/Jumbo_(film_2025)",
  ),
  Film(
    judul: "Dune: Part Two",
    tahun: "2024",
    genre: "Sci-Fi, Petualangan",
    rating: 8.6,
    posterUrl: 'assets/images/dune_part_two.jpg',
    sutradara: "Denis Villeneuve",
    pemeran: "Timothée Chalamet, Zendaya, Florence Pugh, Rebecca Ferguson",
    sinopsis:
        "Paul Atreides melanjutkan perjuangan melawan kekuatan Imperium dan Harkonnen bersama Fremen.",
    wikiUrl: "https://en.wikipedia.org/wiki/Dune:_Part_Two",
  ),
  Film(
    judul: "Oppenheimer",
    tahun: "2023",
    genre: "Biografi, Drama",
    rating: 8.4,
    posterUrl: 'assets/images/oppenheimer.jpg',
    sutradara: "Christopher Nolan",
    pemeran: "Cillian Murphy, Emily Blunt, Matt Damon, Robert Downey Jr.",
    sinopsis:
        "Kisah J. Robert Oppenheimer dan penciptaan bom atom pertama dalam sejarah.",
    wikiUrl: "https://en.wikipedia.org/wiki/Oppenheimer_(film)",
  ),
];

// ================== LOGIN PAGE ==================
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  String? _errorMessage;

  void _login() {
    String username = _usernameController.text.trim();
    String password = _passwordController.text.trim();

    if (password == "236") {
      if (username.isEmpty) {
        setState(() {
          _errorMessage = "Username tidak boleh kosong!";
        });
        return;
      }

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const FilmListPage()),
      );
    } else {
      setState(() {
        _errorMessage = "Password salah! Gunakan 3 digit akhir NIM (236)";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.movie_creation, size: 80, color: Colors.blue),
            const SizedBox(height: 24),
            const Text(
              "Login ke Aplikasi Film",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32),
            TextField(
              controller: _usernameController,
              decoration: const InputDecoration(
                labelText: 'Username',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password (3 digit akhir NIM)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            if (_errorMessage != null)
              Text(
                _errorMessage!,
                style: const TextStyle(color: Colors.red),
              ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _login,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text("LOGIN", style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}

// ================== DAFTAR FILM PAGE ==================
class FilmListPage extends StatefulWidget {
  const FilmListPage({super.key});

  @override
  State<FilmListPage> createState() => _FilmListPageState();
}

class _FilmListPageState extends State<FilmListPage> {
  final Set<String> _favorit = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Film"),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: daftarFilm.length,
        itemBuilder: (context, index) {
          final film = daftarFilm[index];
          final isFav = _favorit.contains(film.judul);

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => FilmDetailPage(
                      film: film,
                      isFavorit: isFav,
                      onToggleFavorit: (bool value) {
                        setState(() {
                          if (value) {
                            _favorit.add(film.judul);
                          } else {
                            _favorit.remove(film.judul);
                          }
                        });
                      },
                    ),
                  ),
                );
              },
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(4),
                      bottomLeft: Radius.circular(4),
                    ),
                    child: Image.asset(
                      film.posterUrl,
                      width: 100,
                      height: 150,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 100,
                          height: 150,
                          color: Colors.grey[300],
                          child: const Icon(Icons.movie, size: 50),
                        );
                      },
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            film.judul,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text("${film.tahun} • ${film.genre}"),
                          Text("Rating: ${film.rating} ★"),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: IconButton(
                      onPressed: () {
                        setState(() {
                          if (isFav) {
                            _favorit.remove(film.judul);
                          } else {
                            _favorit.add(film.judul);
                          }
                        });
                      },
                      icon: Icon(
                        isFav ? Icons.bookmark : Icons.bookmark_border,
                        color: isFav ? Colors.blue : Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ================== DETAIL FILM PAGE ==================
class FilmDetailPage extends StatelessWidget {
  final Film film;
  final bool isFavorit;
  final ValueChanged<bool> onToggleFavorit;

  const FilmDetailPage({
    super.key,
    required this.film,
    required this.isFavorit,
    required this.onToggleFavorit,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(film.judul),
        actions: [
          IconButton(
            icon: Icon(
              isFavorit ? Icons.bookmark : Icons.bookmark_border,
              color: isFavorit ? Colors.blue : null,
            ),
            onPressed: () => onToggleFavorit(!isFavorit),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              film.posterUrl,
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 300,
                color: Colors.grey[300],
                child: const Center(child: Icon(Icons.movie, size: 100)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    film.judul,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(film.tahun, style: const TextStyle(fontSize: 16)),
                      const SizedBox(width: 16),
                      Text(film.genre, style: const TextStyle(fontSize: 16)),
                      const SizedBox(width: 16),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 20),
                          Text(" ${film.rating}", style: const TextStyle(fontSize: 16)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text("Sutradara", style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(film.sutradara),
                  const SizedBox(height: 12),
                  const Text("Pemeran", style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(film.pemeran),
                  const SizedBox(height: 16),
                  const Text("Sinopsis", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  const SizedBox(height: 8),
                  Text(film.sinopsis, style: const TextStyle(height: 1.5)),
                  const SizedBox(height: 24),
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        final Uri uri = Uri.parse(film.wikiUrl);
                        if (await canLaunchUrl(uri)) {
                          await launchUrl(
                            uri,
                            mode: LaunchMode.externalApplication,
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Tidak bisa membuka link Wikipedia')),
                          );
                        }
                      },
                      icon: const Icon(Icons.open_in_new),
                      label: const Text("Buka di Wikipedia"),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Kembali ke Daftar Film"),
                    ),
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

// flutter run (buat ngerun)
