import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PlansBook(),
    );
  }
}

class PlansBook extends StatelessWidget {
  const PlansBook({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.amber,
          title: const Text('Medicina Natural'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home), text: 'Home'),
              Tab(icon: Icon(Icons.question_mark), text: 'Question'),
              Tab(icon: Icon(Icons.people), text: 'People'),
              Tab(icon: Icon(Icons.info), text: 'Info'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            HomeScreen(),
            Center(child: Text("Question")),
            Center(child: Text("People")),
            Center(child: Text("Info")),
          ],
        ),
      ),
    );
  }
}
