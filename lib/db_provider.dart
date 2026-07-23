import 'package:database_topic/data/local/DB_helper.dart';
import 'package:flutter/cupertino.dart';

class DbProvider extends ChangeNotifier{
  DbHelper dbHepler;
  DbProvider({required this.dbHepler});
  List<Map<String , dynamic>> _mData = [];

  Future<void> addNote(String title, String desc)async{
        bool check = await dbHepler.addNote(mTitle: title, mDesc: desc);
        if(check) {
          _mData = await dbHepler.getAllNote();
          notifyListeners();
        }
  }

  Future<void> updateNote(String title, String desc, int sno)async{
    bool check = await dbHepler.updateNote(mTitle: title, mDesc: desc, sno: sno);
    if(check) {
      _mData = await dbHepler.getAllNote();
      notifyListeners();
    }
  }

  void deleteNote(int sno)async{
    bool check = await dbHepler.deleteNote(sno: sno);
    if(check) {
      _mData = await dbHepler.getAllNote();
      notifyListeners();
    }
  }
  List<Map<String, dynamic>> getNotes() => _mData;

   void getInitialNote() async{
     _mData = await dbHepler.getAllNote();
     notifyListeners();
   }
}

