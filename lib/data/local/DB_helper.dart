import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  ///singleton
  DbHelper._();

  static final DbHelper getInstance = DbHelper._();
  static final String TABLE_NOTE = "note";
  static final String COLUMN_NOTE_SNO = "s_no";
  static final String COLUMN_NOTE_TITLE = "tilte";
  static final String COLUMN_NOTE_DESC = "desc";

  Database? myDB;

  Future<Database> getDB() async{

    myDB ??= await openDB();
    return myDB!;



    // if(myDB!=null){
    //   return myDB!;
    // }else{
    //   myDB = await openDB();
    //   return myDB!;
    // }
  }

  Future<Database> openDB() async{

    Directory appDir = await getApplicationDocumentsDirectory();

    String dbPath = join(appDir.path,"noteDB.db");
    
    return  openDatabase(dbPath, onCreate: (db,version){

      //Create Tables
      db.execute("create table $TABLE_NOTE($COLUMN_NOTE_SNO integer primary key autoincrement, $COLUMN_NOTE_TITLE text, $COLUMN_NOTE_DESC text)");
    }, version: 1);
  }

  Future<bool> addNote({required String mTitle,required String mDesc}) async {
    var db = await getDB();

    int rowEffected = await db.insert(TABLE_NOTE,
        {
          COLUMN_NOTE_TITLE: mTitle,
          COLUMN_NOTE_DESC: mDesc
        });
    return rowEffected>0;
  }
  Future<List<Map<String,dynamic>>> getAllNote() async{
      var db = await getDB();
      List<Map<String , dynamic>> mData = await db.query(TABLE_NOTE);
      return mData;
  }
  //Update data

  Future<bool> updateNote({required String mTitle,required String mDesc, required int sno}) async{
    var db = await getDB();

    int rowEffected = await db.update(TABLE_NOTE, {
      COLUMN_NOTE_TITLE: mTitle,
      COLUMN_NOTE_DESC: mDesc
    }, where: "$COLUMN_NOTE_SNO = $sno");
      return rowEffected>0;
  }

  //Delete data

  Future<bool> deleteNote({required int sno}) async{
    var db = await getDB();
    int rowEffected = await db.delete(TABLE_NOTE, where: "$COLUMN_NOTE_SNO = ?" , whereArgs: [sno]);

    return rowEffected>0;
  }
}