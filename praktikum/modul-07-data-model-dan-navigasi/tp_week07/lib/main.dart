import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class ComicBook {
  final String title;
  final String category;
  final String description;
  final Color themeColor;

  const ComicBook({
    required this.title,
    required this.category,
    required this.description,
    required this.themeColor,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Abidah's Comic Books",
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const ComicListPage(),
    );
  }
}

class ComicListPage extends StatelessWidget {
  const ComicListPage({super.key});

  final List<ComicBook> comicBooks = const [
    ComicBook(
      title: 'Boku no Hero Academia',
      category: 'Manga',
      description:
          'Boku no Hero Academia adalah manga shōnen Jepang karya Kohei Horikoshi yang mengisahkan tentang Izuku Midoriya, seorang anak tanpa kekuatan di dunia di mana hampir semua orang memilikinya. Ia kemudian bertemu All Might dan mulai perjalanan menjadi pahlawan.',
      themeColor: Color(0xFFFDD835),
    ),
    ComicBook(
      title: 'Jujutsu Kaisen',
      category: 'Manga',
      description:
          'Jujutsu Kaisen adalah manga Jepang karya Gege Akutami. Bercerita tentang Yuji Itadori yang terlibat dalam dunia kutukan setelah menelan salah satu jari Ryomen Sukuna. Manga ini terbit di Weekly Shōnen Jump sejak 2018 dan telah diadaptasi menjadi anime populer.',
      themeColor: Color(0xFF2196F3),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2196F3),
        foregroundColor: Colors.black87,
        title: const Text(
          "Abidah's Comic Books",
          style: TextStyle(fontSize: 20),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 4),
        itemCount: comicBooks.length,
        itemBuilder: (context, index) {
          final comic = comicBooks[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 3),
            elevation: 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 6,
              ),
              leading: CircleAvatar(
                radius: 18,
                backgroundColor: comic.themeColor,
              ),
              title: Text(
                comic.title,
                style: TextStyle(
                  color: comic.themeColor,
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                ),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ComicDetailPage(comic: comic),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class ComicDetailPage extends StatelessWidget {
  final ComicBook comic;

  const ComicDetailPage({super.key, required this.comic});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: comic.themeColor,
        foregroundColor: Colors.black87,
        title: Text(
          comic.title,
          style: const TextStyle(fontSize: 20),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              comic.title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: comic.themeColor,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              comic.category,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              comic.description,
              textAlign: TextAlign.left,
              style: const TextStyle(
                fontSize: 14,
                height: 1.45,
                color: Colors.black87,
              ),
            ),
            const Spacer(),
            Center(
              child: TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text(
                  'KEMBALI',
                  style: TextStyle(
                    color: Color(0xFF2196F3),
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}