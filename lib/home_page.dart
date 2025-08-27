import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_sqlite_example/database/database.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    _database();
  }

  Future<void> _database() async {
    final database = await DatabaseSqLite().openConnection();

    /*
      Ele aceita de duas formas:
      database.insert('teste', {'nome': 'Enzo Zamineli'}); // mas nao é bom utilizar muito esse
    */

    // usar esse:
    // database.rawInsert('insert into teste values(null, ?)', ['Mariany Januario Zamineli']);
    // database.rawUpdate('update teste set nome = ? where id = ?', ['Zamineli', 2]);
    // database.rawDelete('delete from teste where id = ?', [3]);
    var result = await database.rawQuery('select * from teste');
    log(result.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('HomePage'),
      ),
      body: Container(),
    );
  }
}
