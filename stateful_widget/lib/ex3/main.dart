import 'package:flutter/material.dart';

List<String> images = [
  "assets/ex3/bird.jpg",
  "assets/ex3/bird2.jpg",
  "assets/ex3/insect.jpg",
  "assets/ex3/girl.jpg",
  "assets/ex3/man.jpg",
];

void main() => runApp(
  MaterialApp(
    debugShowCheckedModeBanner: false, // Why this line ? Can you explain it ?
    home: ImageViewer(),
  ),
);

class ImageViewer extends StatefulWidget {
  const ImageViewer({super.key});

  @override
  State<ImageViewer> createState() => _ImageViewerState();
}

class _ImageViewerState extends State<ImageViewer> {
  int currentIndex = 0;

  void goNext() {
    setState(() {
      currentIndex = (currentIndex + 1) % images.length;
    });
  }

  void goPrevious() {
    setState(() {
      currentIndex = (currentIndex - 1 + images.length) % images.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[50],
      appBar: AppBar(
        backgroundColor: Colors.green[400],
        title: const Text('Image viewer'),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.navigate_before),
            tooltip: 'Go to the previous image',
            onPressed: () => {
              goPrevious(),
            },
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 0, 50, 0),
            child: IconButton(
              icon: const Icon(Icons.navigate_next),
              tooltip: 'Go to the next image',
              onPressed: () => {
                goNext(),
              },
            ),
          ),
        ],
      ),
      body: Image.asset(images[currentIndex]),
    );
  }
}
