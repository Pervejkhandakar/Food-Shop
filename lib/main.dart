import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Food Shop",
      home: MainPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainPage extends StatefulWidget {
  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  late TabController tabController;

  final List<Map<String, String>> items = [
    {"name": "Rice", "price": "250", "img": "https://upload.wikimedia.org/wikipedia/commons/e/e6/Panta_Ilish.jpg"},
    {"name": "Potato", "price": "520", "img": "https://res.cloudinary.com/daxj3l4ed/image/upload/v1724695461/asp8rf11m2u7xj1fyq8s.png"},
    {"name": "Burger", "price": "300", "img":"https://images.squarespace-cdn.com/content/v1/5e484ab628c78d6f7e602d73/1610146740056-57NUBY9TKY6MII2RNG0M/Street-food-in-dhaka-Bhorta.jpg"},
    {"name": "Pizza", "price": "450", "img":"https://upload.wikimedia.org/wikipedia/commons/e/e6/Panta_Ilish.jpg"},
    {"name": "Sandwich", "price": "150", "img": "https://media.istockphoto.com/id/1214177864/photo/massaman-curry-in-a-frying-pan-with-spices-on-the-cement-floor-selective-focus.jpg?s=1024x1024&w=is&k=20&c=o_eUt9q4j3nDHvnAkMBSK1tINsAxpaBnzLg63ja9XUI="},
    {"name": "Pasta", "price": "350", "img": "https://res.cloudinary.com/daxj3l4ed/image/upload/v1724695461/asp8rf11m2u7xj1fyq8s.png"},
    {"name": "Cake", "price": "200", "img":"https://upload.wikimedia.org/wikipedia/commons/e/e6/Panta_Ilish.jpg"},
    {"name": "Juice", "price": "100", "img": "https://upload.wikimedia.org/wikipedia/commons/e/e6/Panta_Ilish.jpg"},
  ];

  List<Map<String, String>> cart = [];

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
  }

  void addToCart(Map<String, String> product) {
    setState(() {
      cart.add(product);
    });
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("${product['name']} added to cart")));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [homePage(), cartPage(), profilePage()];

    return Scaffold(appBar: AppBar(title: Text("Food Shop"),
    centerTitle: true,
      backgroundColor: Colors.green,
    ),
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.green,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  Widget homePage() {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 15),
          const Text(
            "DISCOVER",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
          ),
          TabBar(
            controller: tabController,
            indicatorColor: Colors.green,
            labelColor: Colors.black,
            tabs: const [
              Tab(text: "1st"),
              Tab(text: "2nd"),
              Tab(text: "3rd"),
            ],
          ),
          SizedBox(
            height: 200,
            child: TabBarView(
              controller: tabController,
              children: [
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network("https://images.pexels.com/photos/461198/pexels-photo-461198.jpeg"),
                  ),
                ),
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network("https://images.pexels.com/photos/461198/pexels-photo-461198.jpeg"),
                  ),
                ),
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network("https://images.squarespace-cdn.com/content/v1/5e484ab628c78d6f7e602d73/1610146740056-57NUBY9TKY6MII2RNG0M/Street-food-in-dhaka-Bhorta.jpg"),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            "Recommended Food",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          // Grid: 2 cards per row, 4 rows
          Column(
            children: List.generate(4, (rowIndex) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  cardFood(items[rowIndex * 2]),
                  cardFood(items[rowIndex * 2 + 1]),
                ],
              );
            }),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget cardFood(Map<String, String> product) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailPage(
              images: [
                product['img'] ?? '',
                "https://upload.wikimedia.org/wikipedia/commons/e/e6/Panta_Ilish.jpg  ",
                "https://picsum.photos/300/203"
              ],
              name: product['name'] ?? '',
              price: product['price'] ?? '',
              onAddToCart: () => addToCart(product),
            ),
          ),
        );
      },
      child: Card(
        color: Colors.white,
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          width: 131,
          padding: const EdgeInsets.only(bottom: 8),
          child: Column(
            children: [
              ClipRRect(
                borderRadius:
                const BorderRadius.vertical(top: Radius.circular(20)),
                child: Image.network(
                  product['img'] ?? '',
                  height: 110,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 8),
              Text(product['name'] ?? '',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text("Price: ${product['price'] ?? ''}",
                  style: const TextStyle(color: Colors.green)),
            ],
          ),
        ),
      ),
    );
  }

  Widget cartPage() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const SizedBox(height: 10),
          const Text("Cart",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Expanded(
            child: cart.isEmpty
                ? const Center(child: Text("Cart is empty"))
                : ListView.builder(
              itemCount: cart.length,
              itemBuilder: (context, index) {
                final p = cart[index];
                return ListTile(
                  leading: Image.network(p['img'] ?? '',
                      width: 50, height: 50, fit: BoxFit.cover),
                  title: Text(p['name'] ?? ''),
                  subtitle: Text("Price: ${p['price']}"),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget profilePage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundImage: NetworkImage(
                "https://i.pravatar.cc/150?img=3"), // profile image
          ),
          const SizedBox(height: 20),
          const Text("Parves Khandakar",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const Text("Email: parves@example.com"),
        ],
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final List<String> images;
  final String name;
  final String price;
  final VoidCallback? onAddToCart;

  const DetailPage({
    super.key,
    required this.images,
    required this.name,
    required this.price,
    this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            for (var img in images)
              Padding(
                padding: const EdgeInsets.only(bottom: 15),
                child: Image.network(img,
                    height: 200, width: double.infinity, fit: BoxFit.cover),
              ),
            Text(name,
                style:
                const TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text("Price: $price",
                style: const TextStyle(fontSize: 22, color: Colors.green)),
            const SizedBox(height: 15),
            const Text("This is the selected product information.",
                textAlign: TextAlign.center),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(12),
        color: Colors.white,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          onPressed: () {
            if (onAddToCart != null) onAddToCart!();
            Navigator.pop(context);
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.shopping_cart),
              SizedBox(width: 8),
              Text("Add to Cart", style: TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }
}
