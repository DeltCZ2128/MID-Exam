import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chocolate Chip Cookie Recipe',
      theme: ThemeData(
        primarySwatch: Colors.brown,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  final List<Map<String, String>> steps = [
    {
      "title": "Ingredients",
      "description": "**Chocolate Chip Cookie Ingredients**\n\n• 2 ¼ cups all-purpose flour\n• 1 tsp baking soda\n• 1 tsp salt\n• 1 cup softened butter\n• ¾ cup granulated sugar\n• ¾ cup brown sugar\n• 1 tsp vanilla extract\n• 2 large eggs\n• 2 cups chocolate chips\n• Optional: 1 cup chopped nuts",
      "image": "https://ichef.bbci.co.uk/food/ic/food_16x9_1600/recipes/chocolateandmacadami_83825_16x9.jpg"
    },
    {
      "title": "Step 1",
      "description": "**Mix Dry Ingredients**\n\nWhisk together flour, baking soda, and salt.",
      "image": "https://www.inthekitchenwithmatt.com/wp-content/uploads/2023/12/whisking-the-dry-ingredients.webp"
    },
    {
      "title": "Step 2",
      "description": "**Cream Butter and Sugars**\n\nBeat butter, granulated sugar, brown sugar, and vanilla until creamy.",
      "image": "https://www.recipessimple.com/wp-content/uploads/2023/10/Brown-sugar-and-butter-in-bowl.jpg.webp"
    },
    {
      "title": "Step 3",
      "description": "**Add Eggs**\n\nBeat in eggs one at a time.",
      "image": "https://tse2.mm.bing.net/th/id/OIP.kYFw8hYFMnABiGvHhjAqbwHaE8?rs=1&pid=ImgDetMain&o=7&rm=3"
    },
    {
      "title": "Step 4",
      "description": "**Combine Wet and Dry**\n\nGradually mix in the dry ingredients.",
      "image": "https://www.recipessimple.com/wp-content/uploads/2023/10/Flour-mixture-added-to-batter.jpg.webp"
    },
    {
      "title": "Step 5",
      "description": "**Add Chocolate Chips**\n\nStir in chocolate chips and optional nuts.",
      "image": "https://3.bp.blogspot.com/-qN_HhkgSWKs/Va7qHBMjd2I/AAAAAAAAutY/ouj-1xbSDD8/s1600/20150721_134128.jpg"
    },
    {
      "title": "Step 6",
      "description": "**Bake Cookies**\n\nScoop dough onto baking sheet and bake at 350°F for 10 minutes.",
      "image": "https://cdn.loveandlemons.com/wp-content/uploads/2016/09/IMG_9045-580x508.jpg"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Baking Tutorial'),
        centerTitle: true,
      ),
      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.brown.shade100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Image.network(
                      'https://tse1.mm.bing.net/th/id/OIP.ysljy_S_vzpsG-DmBdH2cAHaE8?rs=1&pid=ImgDetMain&o=7&rm=3',
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Recipe Steps',
                    style: TextStyle(fontSize: 18, color: Colors.brown),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: steps.length,
                itemBuilder: (context, index) {
                  final step = steps[index];
                  return ListTile(
                    leading: Icon(Icons.cookie, color: Colors.brown),
                    title: Text(step["title"]!, style: TextStyle(color: Colors.brown)),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => StepPage(
                            title: step["title"]!,
                            description: step["description"]!,
                            imageUrl: step["image"]!,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Center(
              child: Image.network(
                'https://ichef.bbci.co.uk/food/ic/food_16x9_1600/recipes/chocolateandmacadami_83825_16x9.jpg',
                height: 200,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'CHOCOLATE CHIP COOKIE',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.brown.shade700,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              'Step-by-step baking guide',
              style: TextStyle(fontSize: 18, color: Colors.grey.shade700),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class StepPage extends StatelessWidget {
  final String title;
  final String description;
  final String imageUrl;

  const StepPage({
    required this.title,
    required this.description,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Image.network(imageUrl, height: 220, fit: BoxFit.cover),
            const SizedBox(height: 20),
            Text(
              title,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.brown),
            ),
            const SizedBox(height: 10),
            Text(
              description,
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.left,
            ),
          ],
        ),
      ),
    );
  }
}
