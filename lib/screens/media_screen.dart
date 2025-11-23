import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import '../widgets/main_appbar.dart';
import '../widgets/main_drawer.dart';

class MediaScreen extends StatelessWidget {
  const MediaScreen({Key? key}) : super(key: key);

  List<String> _images() {
    // Adjust number to 36 in your assets
    return List<String>.generate(24, (i) => 'assets/images/news${i + 1}.jpg');
  }

  @override
  Widget build(BuildContext context) {
    final images = _images();
    return Scaffold(
      appBar: const MainAppBar(title: 'Media'),
      drawer: const MainDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: images.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: MediaQuery.of(context).size.width > 900 ? 4 : (MediaQuery.of(context).size.width > 600 ? 3 : 2),
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemBuilder: (ctx, i) {
            return GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => FullImageView(imagePath: images[i]))),
              child: ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.asset(images[i], fit: BoxFit.cover)),
            );
          },
        ),
      ),
    );
  }
}

class FullImageView extends StatelessWidget {
  final String imagePath;
  const FullImageView({Key? key, required this.imagePath}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: PhotoView(imageProvider: AssetImage(imagePath)),
    );
  }
}