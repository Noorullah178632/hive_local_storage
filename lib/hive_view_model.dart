import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';

class HiveViewModel extends ChangeNotifier {
  List<Map<String, dynamic>> _items = [];
  List<Map<String, dynamic>> get items => _items;

  //function to get the hive box instance
  Future<Box> _getBox() async {
    return await Hive.openBox("Items");
  }

  //load all data
  Future<void> fetchItems() async {
    final box = await _getBox();
    _items = box.values.map((e) => Map<String, dynamic>.from(e)).toList();
    notifyListeners();
  }

  //add data
  Future<void> addItem(String title, String desc) async {
    final box = await _getBox();
    await box.add({"title": title, "description": desc});
    await fetchItems();
  }

  //update value
  Future<void> updateItem(int index, String title, String desc) async {
    final box = await _getBox();
    await box.putAt(index, {"title": title, "description": desc});
    await fetchItems();
  }

  //delete data
  Future<void> deleteItem(int index) async {
    final box = await _getBox();
    await box.deleteAt(index);
    await fetchItems();
  }

  //delete all data from the box
  Future<void> deleteAllData() async {
    final box = await _getBox();
    await box.clear();
    await fetchItems();
  }

  //make the constrcutor to call the fectch data list
  HiveViewModel() {
    fetchItems();
  }
}
