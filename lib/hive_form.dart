import 'package:flutter/material.dart';
import 'package:hive_local_data/next_screen.dart';

class HiveForm extends StatefulWidget {
  const HiveForm({super.key});

  @override
  State<HiveForm> createState() => _HiveFormState();
}

class _HiveFormState extends State<HiveForm> {
  // title controller
  TextEditingController titleController = TextEditingController();
  //description controller
  TextEditingController desController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Center(
          child: Column(
            children: [
              TextField(
                controller: titleController,
                decoration: InputDecoration(labelText: 'Name'),
              ),
              SizedBox(height: 10),
              TextField(
                controller: desController,
                decoration: InputDecoration(labelText: 'Email'),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => NextScreen()),
                  );
                },
                child: Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
