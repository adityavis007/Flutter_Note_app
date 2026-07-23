import 'package:database_topic/add_notepage.dart';
import 'package:database_topic/data/local/DB_helper.dart';
import 'package:database_topic/db_provider.dart';
import 'package:database_topic/setting_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget{
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  //List<Map<String, dynamic>> allNotes = [];
  //DbHelper? dbRef;



  @override
  void initState() {
    super.initState();
    context.read<DbProvider>().getInitialNote();

    // dbRef = DbHelper.getInstance;
    // getNotes();
  }

  // void getNotes() async{
  // allNotes = await dbRef!.getAllNote();
  // setState(() {
  //
  // });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Note"),
        actions: [
          PopupMenuButton(itemBuilder: (_){
            return [
              PopupMenuItem(child: Row(
                children: [
                  Icon(Icons.settings),
                  SizedBox(width: 11,),
                  Text('Setting'),
                ]
            ),onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> SettingPage()));
              },
              )];
          })
        ],
      ),
      body: Consumer<DbProvider>(builder: (ctx,provider,__){

          List<Map<String , dynamic>> allNotes = provider.getNotes();

            return allNotes.isNotEmpty? ListView.builder(
                itemCount: allNotes.length,
                itemBuilder: (_,index){
                  return ListTile(
                    leading: Text('${index+1}'),
                    title :Text(allNotes[index][DbHelper.COLUMN_NOTE_TITLE]),
                    subtitle: Text(allNotes[index][DbHelper.COLUMN_NOTE_DESC]),
                    trailing: SizedBox(
                      width: 57,
                      child: Row(
                        children: [
                          InkWell(
                              onTap: (){
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => AddNotePage(
                                      isUpdate: true,
                                      sno: allNotes[index][DbHelper.COLUMN_NOTE_SNO],
                                      title: allNotes[index][DbHelper.COLUMN_NOTE_TITLE],
                                      desc: allNotes[index][DbHelper.COLUMN_NOTE_DESC],
                                    ),
                                  ),
                                );
                                // showModalBottomSheet(context: context,
                                //     builder:(context){
                                //   TitleController.text = allNotes[index][DbHelper.COLUMN_NOTE_TITLE];
                                //   DescController.text = allNotes[index][DbHelper.COLUMN_NOTE_DESC];
                                //       return gatBottomSheetWidget(isUpdate: true, sno: allNotes[index][DbHelper.COLUMN_NOTE_SNO]);
                                // });
                              },
                              child: Icon(Icons.edit, color: Colors.grey,)),
                          SizedBox(width: 8,),
                          InkWell(
                              onTap: () async{
                                context.read<DbProvider>().deleteNote(allNotes[index][DbHelper.COLUMN_NOTE_SNO]);
                                // bool check = await dbRef!.deleteNote(sno: allNotes[index][DbHelper.COLUMN_NOTE_SNO]);
                                // if(check){
                                //   getNotes();
                                // }
                              },
                              child: Icon(Icons.delete, color: Colors.redAccent))
                        ],
                      ),
                    ),
                  );
                }):Center(
              child: Text('No Note yet!!'),
            );
      },),

      floatingActionButton: FloatingActionButton(onPressed: () async{

        Navigator.push(context, MaterialPageRoute(builder: (context)=> AddNotePage()));
        // showModalBottomSheet(context: context,
        //     builder:(context){
        //       TitleController.clear();
        //       DescController.clear();
        //         return gatBottomSheetWidget();
        //     });
      },child: Icon(Icons.add),
      ),
    );
  }
  // Widget gatBottomSheetWidget({bool isUpdate = false, int sno = 0}){
  //   return
  // }
}