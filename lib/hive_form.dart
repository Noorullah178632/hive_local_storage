import 'package:flutter/material.dart';
import 'package:hive_local_data/hive_view_model.dart';
import 'package:hive_local_data/next_screen.dart';
import 'package:provider/provider.dart';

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
      body: Center(
        child: Container(
          padding: EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              TextField(
                controller: titleController,
                decoration: InputDecoration(labelText: 'Title'),
              ),
              SizedBox(height: 10),
              TextField(
                controller: desController,
                decoration: InputDecoration(labelText: 'Description'),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  //make a vm for view model
                  final vm = context
                      .read<
                        HiveViewModel
                      >(); //we make it false because we don't wanna rebuild the UI
                  await vm.addItem(titleController.text, desController.text);
                  //clear the text field
                  titleController.clear();
                  desController.clear();
                  //navigate to another screen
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
