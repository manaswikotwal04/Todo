// import 'package:advance_to_do/Model.dart';
// import 'package:flutter/material.dart';
// import 'package:path/path.dart';
// import 'package:sqflite/sqflite.dart';

// late Database database;


// Future<void> insertTodoData(ToDoModel obj) async {
//   await database.insert(
//     "Todo",
//     obj.todoMap(),
//     conflictAlgorithm: ConflictAlgorithm.replace,
//   );
//   print("Inserted");
// }

// Future<List<Map<String, dynamic>>> getTodoCart() async {
//   return await database.query("Todo");
// }

// Future<void> deleteOrderData(int todoId) async {
//   await database.delete("Todo", where: 'TodoId=?', whereArgs: [todoId]);
// }

// Future<void> dbConnection() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   database = await openDatabase(
//     join(await getDatabasesPath(), "Todo1.db"),
//     version: 1,
//     onCreate: (db, version) async {
//       await db.execute('''
//         CREATE TABLE Todo(
//           TodoId INTEGER PRIMARY KEY AUTOINCREMENT,
//           Title TEXT,
//           Desc TEXT,
//           date TEXT
//         )
//       ''');
//     },
//   );
//   print("Table created");
// }


import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class Sqflitehelper {

  Future<Database> createDb() async {
    Database db = await openDatabase(
      join(await getDatabasesPath(), "TodoDB.db"),
      version: 1,
      onCreate:(db, version) {
        db.execute(
          '''
            CREATE TABLE ToDo(
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              title TEXT,
              description TEXT,
              date TEXT
            )
          '''
        );
      }
    );

    return db;
  }

  Future<List<Map>> getTodoData() async {

    Database localDB = await createDb();
    List<Map> dataList = await localDB.query("ToDo");
    return dataList;

  }

  void addTodoData(Map<String, dynamic> obj) async {
    Database localDB = await createDb();
    localDB.insert(
      "ToDo",
      obj,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );

  }

  void updateTodoData(Map<String, dynamic> obj) async {
    Database localDB = await createDb();
    await localDB.update(
      "ToDo",
      obj,
      where: "id=?",
      whereArgs: [obj['id']],
    );

  }

  void deleteTodoData(int index) async {
    Database localDB = await createDb();
    await localDB.delete(
      "ToDo",
      where: "id=?",
      whereArgs: [index],
    );

  }
}