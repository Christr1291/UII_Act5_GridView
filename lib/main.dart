import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Compucompra',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> imageUrls = [
      'https://raw.githubusercontent.com/Christr1291/imagenes_de_github/refs/heads/main/Tipos-de-torres-chasis-o-cajas-para-PC-4.jpg',
      'https://raw.githubusercontent.com/Christr1291/imagenes_de_github/refs/heads/main/conector.jpg',
      'https://raw.githubusercontent.com/Christr1291/imagenes_de_github/refs/heads/main/images.jpg',
      'https://raw.githubusercontent.com/Christr1291/imagenes_de_github/refs/heads/main/laptopchida.jpg',
      'https://raw.githubusercontent.com/Christr1291/imagenes_de_github/refs/heads/main/monitorchidatmb.jpg',
      'https://raw.githubusercontent.com/Christr1291/imagenes_de_github/refs/heads/main/ratonapple.jpg',
      'https://raw.githubusercontent.com/Christr1291/imagenes_de_github/refs/heads/main/sepaquesea.jpg',
      'https://raw.githubusercontent.com/Christr1291/imagenes_de_github/refs/heads/main/tecladointeresante.jpg',
      'https://raw.githubusercontent.com/Christr1291/imagenes_de_github/refs/heads/main/557047869-0171fd28-cdcb-4dea-85ca-f2058c26a4f0.png',
      'https://raw.githubusercontent.com/Christr1291/imagenes_de_github/refs/heads/main/557047766-4123f606-13c5-4b49-8c3c-46c1a170be2c.png',
      'https://raw.githubusercontent.com/Christr1291/imagenes_de_github/refs/heads/main/557047659-4c5f13db-600c-4beb-94a1-92a3bfd4baaf.png',
      'https://raw.githubusercontent.com/Christr1291/imagenes_de_github/refs/heads/main/557047558-64f097b8-b234-4550-bb07-cf7f3504c1c3.png',
      'https://raw.githubusercontent.com/Christr1291/imagenes_de_github/refs/heads/main/557046290-96b52817-1769-49bb-b32d-5528120eb4c8.png',
      'https://raw.githubusercontent.com/Christr1291/imagenes_de_github/refs/heads/main/51UTK4mHf9L._AC_UF1000%2C1000_QL80_.jpg'
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Compucompra',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF4169E1),
      ),
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        itemCount: imageUrls.length,
        itemBuilder: (context, index) {
          return Card(
            child: Column(
              children: [
                Expanded(
                  child: Image.network(
                    imageUrls[index],
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.error, color: Colors.red, size: 50);
                    },
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text('Cables'),
                ),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.star),
                    Icon(Icons.star),
                    Icon(Icons.star),
                    Icon(Icons.star),
                    Icon(Icons.star_border),
                  ],
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
