import 'package:flutter/material.dart';

class ListItem extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color buttonColor;

  const ListItem({
    required this.text,
    required this.onPressed,
    required this.buttonColor,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          padding: const EdgeInsets.symmetric(vertical: 18.0, horizontal: 22.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 6,
          shadowColor: buttonColor.withOpacity(0.4),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.w600,
            height: 1.4,
          ),
        ),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final List<String> items = [
    "Start your day with a purpose: Morning is a time to set goals and intentions.",
    "Embrace productivity: The afternoon is when we push forward, grow, and get things done.",
    "Reflect and wind down: Evening is for reflection and relaxation. Acknowledge your progress.",
    "Prepare for tomorrow: At night, rest and recharge to prepare for a new day ahead."
  ];

  final TextEditingController customController = TextEditingController();

  void handleItemClick(String item) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Item Clicked"),
        content: Text(item),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void addItem() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add a Life Cycle"),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: TextField(
          controller: customController,
          decoration: InputDecoration(
            hintText: "Enter your note/quote",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            contentPadding: const EdgeInsets.all(12),
          ),
          maxLines: 3,
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                if (customController.text.trim().isNotEmpty) {
                  items.add(customController.text.trim());
                  customController.clear();
                }
              });
              Navigator.pop(context);
            },
            child: const Text('Add', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  void deleteItem(String item) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete Quote?"),
        content: Text(item),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        actions: [
          TextButton(
            onPressed: () {
              setState(() => items.remove(item));
              Navigator.pop(context);
            },
            child: const Text('Yes', style: TextStyle(color: Colors.red)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('No'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const pink = Color(0xFFD190A6);
    const blue = Color(0xFF7EBFDD);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Inspiring Life Cycle Quotes"),
        backgroundColor: pink,
        centerTitle: true,
        elevation: 3,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const Text(
            "Select a life cycle quote:",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (_, index) => ListItem(
                text: items[index],
                onPressed: () => handleItemClick(items[index]),
                buttonColor: index.isEven ? pink : blue,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: addItem,
                  icon: const Icon(Icons.add, color: Colors.white),
                  label: const Text("Add Item"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: pink,
                    padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                ElevatedButton.icon(
                  onPressed: items.isNotEmpty ? () => deleteItem(items.last) : null,
                  icon: const Icon(Icons.delete, color: Colors.white),
                  label: const Text("Delete Item"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: pink,
                    padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    disabledBackgroundColor: Colors.grey[400],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

void main() => runApp(const MaterialApp(home: MyHomePage()));
