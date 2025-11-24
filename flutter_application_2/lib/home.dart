import 'package:flutter/material.dart';
import 'films.dart';
class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
  int selectedFilmIndex = 0;
  bool addPopcorn = false;
  bool addSoda = false;
  double getTotalPrice() {
    double total = films[selectedFilmIndex].price;
    if (addPopcorn) total += 5;
    if (addSoda) total += 3;
    return total;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cinema Booking"),
        backgroundColor: Colors.redAccent,
        actions: [
          IconButton(
            icon: const Icon(Icons.receipt_long),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: const Text("Your Order"),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Film: ${films[selectedFilmIndex].name}"),
                        const SizedBox(height: 10),
                        const Text("Snacks:"),
                        if (addPopcorn) const Text(" Popcorn (+\$5)"),
                        if (addSoda) const Text("Soda (+\$3)"),
                        const SizedBox(height: 20),
                        Text(
                          "Total: \$${getTotalPrice().toStringAsFixed(2)}",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    actions: [
                      TextButton(
                        child: const Text("Close"),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Choose a Film:",style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
              ...List.generate(films.length, (index) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RadioListTile(
                      title: Text(films[index].name),
                      value: index,
                      groupValue: selectedFilmIndex,
                      onChanged: (value) {
                        setState(() {
                          selectedFilmIndex = value!;
                        });
                      },
                    ),
                    SizedBox(
                      height: 150,
                      width: double.infinity,
                      child: Image.asset(films[index].imagePath, fit: BoxFit.contain),
                    ),
                  ],
                );
              }),
              const Divider(height: 40),
              const Text(
                "Snacks:",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              CheckboxListTile(
                title: const Text("Add Popcorn (+\$5)"),
                value: addPopcorn,
                onChanged: (v) {
                  setState(() => addPopcorn = v!);
                },
              ),
              CheckboxListTile(
                title: const Text("Add Soda (+\$3)"),
                value: addSoda,
                onChanged: (v) {
                  setState(() => addSoda = v!);
                },
              ),
              Center(
                child: Text(
                  "Total Price: \$${getTotalPrice().toStringAsFixed(2)}",
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
