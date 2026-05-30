import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/pics_provider.dart';
import 'image_view_page.dart';

class PhotosPage extends StatelessWidget {
  final String author;

  const PhotosPage({
    super.key,
    required this.author,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        foregroundColor: Colors.black,
        title: Text(
          author,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Consumer<PicsProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final allPics = provider.photos;

          final authorPhotos = allPics
              .where(
                (e) => e.author == author,
              )
              .toList();

          if (authorPhotos.isEmpty) {
            return const Center(
              child: Text(
                "No Photos Found",
              ),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: authorPhotos.length,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.8,
            ),
            itemBuilder: (context, index) {
              final pic = authorPhotos[index];

              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ImageViewPage(
                        photos: authorPhotos,
                        initialIndex: index,
                      ),
                    ),
                  );
                },
                child: Hero(
                  tag: pic.id,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black
                              .withOpacity(0.1),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius:
                          BorderRadius.circular(18),
                      child: Image.network(
                        pic.downloadUrl,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}