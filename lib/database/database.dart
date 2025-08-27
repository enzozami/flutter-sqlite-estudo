import 'dart:developer';

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseSqLite {
  Future<Database> openConnection() async {
    final databasePath = await getDatabasesPath();
    final databaseFinalPath = join(databasePath, 'SQLITE_EXAMPLE');

    return await openDatabase(
      databaseFinalPath,
      version: 2,
      onConfigure: (db) async {
        log('onConfigure sendo chamado.');
        await db.execute('PRAGMA foreign_keys = ON');
      },
      // Chamado somente no momento de criação do banco de dados
      // Primeira vez que carrega o aplicativo
      onCreate: (db, version) {
        log('onCreate Chamado');
        final batch = db.batch();
        // é aqui que vai usar a escrita em multiplas linhas
        batch.execute('''
create table teste (
id Integer primary key autoincrement, 
nome varchar(200)
)
''');

        batch.execute('''
            create table produto(
              id Integer primary key autoincrement,
              nome varchar(200)
            )
          ''');

        batch.execute('''
            create table categoria(
              id Integer primary key autoincrement,
              nome varchar(200)
            )
          ''');

        batch.commit();
      },
      // Chamado sempre que houver uma alteração no version (1 -> 2)
      onUpgrade: (db, oldVersion, newVersion) {
        log('onUpgrade Chamado');
        final batch = db.batch();

        if (oldVersion == 1) {
          batch.execute('''
            create table produto(
              id Integer primary key autoincrement,
              nome varchar(200)
            )
          ''');
        }
        // if (oldVersion == 2) {
        //   batch.execute('''
        //     create table categoria(
        //       id Integer primary key autoincrement,
        //       nome varchar(200)
        //     )
        //   ''');
        // }

        batch.commit();
      },
      // Chamado sempre que houver uma alturação no version (2 -> 1)
      onDowngrade: (db, oldVersion, newVersion) {
        log('onDowngrade Chamado');

        final batch = db.batch();

        if (oldVersion == 3) {
          batch.execute('''
            drop table categoria;
          ''');
        }
        batch.commit();
      },
    );
  }
}
