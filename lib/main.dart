import 'package:flutter/material.dart';

void main() {
  runApp(const PhysicsWidgetApp());
}

class PhysicsWidgetApp extends StatelessWidget {
  const PhysicsWidgetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PhysicsWidget(),
    );
  }
}

class PhysicsWidget extends StatefulWidget {
  const PhysicsWidget({super.key});

  @override
  State<PhysicsWidget> createState() => _PhysicsWidgetState();
}

class _PhysicsWidgetState extends State<PhysicsWidget> {
  final List<Color> ballColors = [Colors.red, Colors.green, Colors.blue];
  final Map<Color, bool> matched = {};

  @override
  void initState() {
    super.initState();
    for (var color in ballColors) {
      matched[color] = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {},
        ),
        title: const Text("Physics Playground"),
        backgroundColor: Colors.white,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // Draggable balls row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: ballColors.map((color) {
              return matched[color] == true
                  ? const SizedBox(width: 60, height: 60)
                  : Draggable<Color>(
                      data: color,
                      feedback: ball(color, 60),
                      childWhenDragging: ball(color.withOpacity(0.3), 60),
                      child: ball(color, 60),
                    );
            }).toList(),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: ballColors.map((color) {
              return DragTarget<Color>(
                builder: (context, candidateData, rejectedData) {
                  bool isActive = candidateData.isNotEmpty;
                  bool isMatched = matched[color] ?? false;

                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: isMatched
                          ? color
                          : isActive
                          ? color.withOpacity(0.3)
                          : color.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: color, width: 3),
                    ),
                  );
                },
                onWillAccept: (draggedColor) => true,
                onAccept: (draggedColor) {
                  setState(() {
                    if (draggedColor == color) {
                      matched[color] = true;
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: const Text("Wrong container! Try again."),
                          backgroundColor: Colors.red,
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    }
                  });
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget ball(Color color, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.6),
            blurRadius: 8,
            spreadRadius: 2,
          ),
        ],
      ),
    );
  }
}
