import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: CardGamePage()));

class CardGamePage extends StatefulWidget {
  const CardGamePage({super.key});
  @override
  State<CardGamePage> createState() => _CardGamePageState();
}

class _CardGamePageState extends State<CardGamePage> {
  final List<String> families = ['carreau', 'coeur', 'pique', 'trefle'];

  List<Map<String, dynamic>> cards = List.generate(
    8,
    (index) => {'value': index + 1, 'family': 'carreau'},
  );

  void changeFamily(int index) {
    setState(() {
      int currentFamilyIndex = families.indexOf(cards[index]['family']);
      int nextFamilyIndex = (currentFamilyIndex + 1) % families.length;
      cards[index]['family'] = families[nextFamilyIndex];
    });
  }

  void rotateCards() {
    setState(() {
      var lastCard = cards.removeLast();
      cards.insert(0, lastCard);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 173, 167, 167),
      appBar: AppBar(title: const Text('TP Carte Flutter')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            buildRow([0, 1, 2]),
            buildRow([7, -1, 3]),
            buildRow([6, 5, 4]),
          ],
        ),
      ),
    );
  }

  Widget buildRow(List<int> indices) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: indices.map((index) {
        if (index == -1) {
          return GestureDetector(
            onTap: rotateCards,
            child: Container(
              width: 150,
              height: 225,
              margin: const EdgeInsets.all(4),
              color: Colors.transparent,
            ),
          );
        }
        return GestureDetector(
          onTap: () => changeFamily(index),
          child: Container(
            margin: const EdgeInsets.all(4),
            width: 150,
            height: 225,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(
                image: AssetImage(
                  'assets/images/${cards[index]['family']}_${cards[index]['value']}.png',
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
