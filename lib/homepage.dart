import 'package:flutter/material.dart';
import 'package:assignment_six_jidan411/profie_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("HomePage"),
        backgroundColor: Colors.blueGrey,
      ),

      // Drawer FIXED
      endDrawer: Drawer(
        child: ListView(
          children: [
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Colors.blueGrey),
              accountName: Text("Name"),
              accountEmail: Text("Email"),
            ),

            ListTile(
              onTap: () {
                Navigator.pop(context);
              },
              leading: const Icon(Icons.home),
              title: const Text("Homepage"),
            ),

            const Divider(),

            ListTile(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProfilePage()),
                );
              },
              leading: const Icon(Icons.person),
              title: const Text("Profile"),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        child: const Icon(Icons.add),
      ),

      body: Column(
        children: [
          const SizedBox(height: 20),
          Image.asset("assets/images/flutter.png", height: 200, width: 200),

          const SizedBox(height: 10),
          const Text(
            "Homepage",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 25,
              color: Colors.blueGrey,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          // FIX: Better button layout
          Wrap(
            spacing: 15,
            runSpacing: 15,
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProfilePage(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  foregroundColor: Colors.white,
                  fixedSize: const Size(150, 40),
                ),
                child: const Text("Elevated"),
              ),

              ElevatedButton(onPressed: () {}, child: const Text("Hello")),

              OutlinedButton(onPressed: () {}, child: const Text("Outlined")),

              TextButton(onPressed: () {}, child: const Text("Hello")),
            ],
          ),
        ],
      ),
    );
  }
}
