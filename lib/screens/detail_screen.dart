import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/article_model.dart';

class DetailScreen extends StatefulWidget {
  final Article article;
  const DetailScreen({super.key, required this.article});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool _isFav = false;

  void _toggleFavorite() async {
    final collection = FirebaseFirestore.instance.collection('favorites');
    
    if (!_isFav) {
      await collection.doc(widget.article.id.toString()).set({
        'id': widget.article.id,
        'title': widget.article.title,
        'image_url': widget.article.imageUrl,
        'news_site': widget.article.newsSite,
        'timestamp': FieldValue.serverTimestamp(),
      });
      setState(() => _isFav = true);
    } else {
      await collection.doc(widget.article.id.toString()).delete();
      setState(() => _isFav = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Artikel'),
        actions: [
          IconButton(
            icon: Icon(Icons.favorite, color: _isFav ? Colors.red : Colors.grey),
            onPressed: _toggleFavorite,
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              widget.article.imageUrl, 
              width: double.infinity, 
              height: 250, 
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Image.network('https://images.unsplash.com/photo-1451187580459-43490279c0fa?w=800', fit: BoxFit.cover),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.article.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('Penerbit: ${widget.article.newsSite}', style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                  const Divider(height: 30),
                  Text(widget.article.summary, style: const TextStyle(fontSize: 16, height: 1.5)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}