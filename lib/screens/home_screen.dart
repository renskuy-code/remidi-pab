import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/article_model.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _apiService = ApiService();
  List<Article> _articles = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadNews();
  }

  void _loadNews() async {
    var data = await _apiService.fetchArticles();
    setState(() {
      _articles = data;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SpaceNews Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.indigo.shade50,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Headline Banner Berita Indeks Teratas [0]
                  if (_articles.isNotEmpty) ...[
                    GestureDetector(
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(article: _articles[0]))),
                      child: Container(
                        height: 220,
                        width: double.infinity,
                        child: Stack(
                          children: [
                            Positioned.fill(
                              child: Image.network(
                                _articles[0].imageUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  // Backup apabila tautan API terkena CORS di web renderer
                                  return Image.network(
                                    'https://images.unsplash.com/photo-1451187580459-43490279c0fa?w=800',
                                    fit: BoxFit.cover,
                                  );
                                },
                              ),
                            ),
                            Positioned.fill(
                              child: Container(
                                decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [Colors.transparent, Colors.black87],
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 16,
                              left: 16,
                              right: 16,
                              child: Text(
                                _articles[0].title,
                                style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                  const Padding(
                    padding: EdgeInsets.only(left: 16.0, top: 20.0, bottom: 8.0),
                    child: Text('Kumpulan Berita Internasional', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                  // List Feed Berita Sisa
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _articles.length,
                    itemBuilder: (context, index) {
                      final item = _articles[index];
                      if (index == 0) return const SizedBox.shrink();

                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(8),
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              item.imageUrl,
                              width: 90,
                              height: 90,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Image.network(
                                  'https://images.unsplash.com/photo-1506703719100-a0f3a48c0f86?w=200',
                                  width: 90,
                                  height: 90,
                                  fit: BoxFit.cover,
                                );
                              },
                            ),
                          ),
                          title: Text(item.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 6.0),
                            child: Text(item.newsSite, style: const TextStyle(color: Colors.indigo, fontWeight: FontWeight.bold)),
                          ),
                          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(article: item))),
                        ),
                      );
                    },
                  )
                ],
              ),
            ),
    );
  }
}