import 'package:database_topic/data/local/DB_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget{
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Map<String, dynamic>> allNotes = [];
  DbHelper? dbRef;
  TextEditingController TitleController = TextEditingController();
  TextEditingController DescController = TextEditingController();
  String errorMsg = "";

  @override
  void initState() {
    super.initState();
    dbRef = DbHelper.getInstance;
    getNotes();
  }

  void getNotes() async{
  allNotes = await dbRef!.getAllNote();
  setState(() {

  });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Note"),
      ),
      body: allNotes.isNotEmpty? ListView.builder(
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
                      showModalBottomSheet(context: context,
                          builder:(context){
                        TitleController.text = allNotes[index][DbHelper.COLUMN_NOTE_TITLE];
                        DescController.text = allNotes[index][DbHelper.COLUMN_NOTE_DESC];
                            return gatBottomSheetWidget(isUpdate: true, sno: allNotes[index][DbHelper.COLUMN_NOTE_SNO]);
                      });
                    },
                        child: Icon(Icons.edit, color: Colors.grey,)),
                    SizedBox(width: 8,),
                    InkWell(
                        onTap: () async{
                          bool check = await dbRef!.deleteNote(sno: allNotes[index][DbHelper.COLUMN_NOTE_SNO]);
                          if(check){
                            getNotes();
                          }
                        },
                        child: Icon(Icons.delete, color: Colors.redAccent))
                  ],
                ),
              ),
            );
      }):Center(
        child: Text('No Note yet!!'),
      ),

      floatingActionButton: FloatingActionButton(onPressed: () async{

        showModalBottomSheet(context: context,
            builder:(context){
              TitleController.clear();
              DescController.clear();
                return gatBottomSheetWidget();
            });
      },child: Icon(Icons.add),
      ),
    );
  }
  Widget gatBottomSheetWidget({bool isUpdate = false, int sno = 0}){
    return Container(
      padding: EdgeInsets.all(11),
      width: double.infinity,
      child: Column(
        children: [
          Text(isUpdate? 'Update Note':'Add Note', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold,color: Colors.black)),
          SizedBox(height: 12,),
          TextField(
            controller: TitleController,
            decoration: InputDecoration(
                hintText: "Enter a title",
                label: Text('Title'),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(11),
                ),
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11)
                )
            ),
          ),
          SizedBox(height: 12,),
          TextField(
            controller: DescController,
            maxLines: 5,
            decoration: InputDecoration(
                hintText: "Enter a Description",
                label: Text('Description'),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(11),
                ),
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11)
                )
            ),
          ),
          SizedBox(height: 12,),
          Column(
            children: [
              Row(
                children: [
                  Expanded(child: OutlinedButton(onPressed: () async{
                    var title = TitleController.text;
                    var desc = DescController.text;

                    if(title.isNotEmpty && desc.isNotEmpty){
                      setState(() {
                        errorMsg = "";
                      });
                      bool check = isUpdate? await dbRef!.updateNote(mTitle: title, mDesc: desc, sno: sno)
                                             :await dbRef!.addNote(mTitle: title, mDesc: desc);
                      if(check){
                        getNotes();
                      }
                      Navigator.pop(context);
                    }else{
                      setState(() {
                        errorMsg = "Please Fill The All Required Boxes!!";
                      });
                    }
                    TitleController.clear();
                    DescController.clear();

                  }, child: Text(isUpdate ? 'Update Note':'Add Note'))),
                  SizedBox(width: 6,),
                  Expanded(child: OutlinedButton(onPressed: (){
                    Navigator.pop(context);
                  }, child: Text('Cancel'))),
                ],
              ),
              SizedBox(height: 10),

              if (errorMsg.isNotEmpty)
                Center(
                  child: Text(
                    errorMsg,
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),

        ],
      ),
    );
  }
}