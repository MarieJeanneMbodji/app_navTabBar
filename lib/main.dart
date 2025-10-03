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
      title: "Flutter Demo TabBar",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 90, 172, 133),
          foregroundColor: Colors.white,
          title: Text("Demo TabBar"),
          bottom: TabBar(
            labelColor: Colors.white,
            indicatorColor: const Color.fromARGB(255, 146, 246, 149),
            unselectedLabelColor: Colors.grey.shade400,
            tabs: [
              Tab(icon: Icon(Icons.chat_bubble), text: "Discussion"),
              Tab(icon: Icon(Icons.call), text: "Appels"),
              Tab(icon: Icon(Icons.settings), text: "Paramètres"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Container(
              margin: EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: const Color.fromARGB(255, 204, 241, 223),
              ),
              child: Icon(Icons.chat, size: 60),
            ),
            Container(
              margin: EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: const Color.fromARGB(255, 204, 241, 223),
              ),
              child: Icon(Icons.phone, size: 60),
            ),
            Container(
              margin: EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: const Color.fromARGB(255, 204, 241, 223),
              ),
              child: Icon(Icons.settings, size: 60),
            ),
          ],
        ),
      ),
    );
  }
}
