import 'dart:nativewrappers/_internal/vm/lib/ffi_allocation_patch.dart';

import 'package:hive_flutter/adapters.dart';

class HiveFunctions {
  //make a hive box
  static Future openBox(dynamic boxName) async {
    return await Hive.openBox(boxName);
  }

  // add function
  static Future addValue(Map<String, dynamic> item) async {
    var box = await openBox("items");
    await box.add(item);
  }

  //Update function
  static Future updateValue(int index, Map<String, dynamic> item) async {
    var box = await openBox("items");
    await box.putAt(index, item);
  }

  //get values function
  static Future getValue(int index) async {
    var box = await openBox("items");
    return Map<String, dynamic>.from(box.getAt(index));
  }

  //get all value of hive
  static Future getAllValue() async {
    var box = await openBox("items");
    return box.values.toList();
  }

  //delete valuse function
  static Future deleteValue(int index) async {
    var box = await openBox("items");
    await box.deleteAt(index);
  }

  //delete all the box
  static Future deleteHiveData() async {
    var box = await openBox("items");
    await box.clear();
  }

  //remove data as well as the box
  static Future deleteBox() async {
    var box = await openBox("items");
    await box.deleteFromDisk();
  }
}
