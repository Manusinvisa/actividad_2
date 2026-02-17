import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          _plantsCard(context),
          _plantsCard(context),
        ],
      ),
    );
  }

  Widget _plantsCard(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: SizedBox(
        height: 125,
        width: MediaQuery.of(context).size.width,
        child: Card(
          child: Row(
            children: [
              Container(
                width: 125,
                height: 125,
                child: const ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                  child: Image(
                    image: NetworkImage(
                        'https://i.blogs.es/xxxx/planta.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Quicksand",
                    style: TextStyle(fontSize: 16),
                  ),
                  SizedBox(height: 4),
                  Text("Planta medicinal"),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
