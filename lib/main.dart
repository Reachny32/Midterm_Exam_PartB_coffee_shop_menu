import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Reachny's Coffee Shop",
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const MenuScreen(),
    );
  }
}

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // List data for our 4 beautiful coffees
    final List<Map<String, String>> coffeeMenu = [
      {
        'name': 'Cappuccino',
        'price': '\$4.50',
        'size': 'Large',
      },
      {
        'name': 'Iced Latte',
        'price': '\$4.95',
        'size': 'Medium',
      },
      {
        'name': 'Americano',
        'price': '\$3.50',
        'size': 'Large',
      },
      {
        'name': 'Espresso',
        'price': '\$3.80',
        'size': 'Small',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFFDFBF7),
      appBar: AppBar(
        title: const Text(
          "Reachny's Coffee Shop",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF4A2C11),
        elevation: 4,
      ),
      // GridView makes a beautiful 2x2 layout so everything fits on one screen
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: coffeeMenu.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 2 columns
            crossAxisSpacing: 12.0, // Space between left and right cards
            mainAxisSpacing: 12.0, // Space between top and bottom cards
            childAspectRatio: 0.65, // Adjusts the height-to-width ratio to fit perfectly
          ),
          itemBuilder: (context, index) {
            final coffee = coffeeMenu[index];

            return Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Small Coffee Icon
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: const BoxDecoration(
                        color: Color(0xFFF5EBE0),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.coffee,
                        size: 35,
                        color: Color(0xFF4A2C11),
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Coffee Name
                    Text(
                      coffee['name']!,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2C1A0C),
                      ),
                    ),
                    const SizedBox(height: 4),
                    // Price
                    Text(
                      coffee['price']!,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF8B5A2B),
                      ),
                    ),
                    // Size
                    Text(
                      'Size: ${coffee['size']}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // 5 Stars (shrunk down to fit nicely)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        5,
                            (index) => const Icon(
                          Icons.star_rounded,
                          color: Colors.amber,
                          size: 14,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Order button adjusted for Grid sizing
                    SizedBox(
                      width: double.infinity,
                      height: 36,
                      child: ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${coffee['name']} added! ☕'),
                              duration: const Duration(seconds: 1),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF4A2C11),
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          'Order Now',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}