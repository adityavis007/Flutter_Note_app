import 'package:database_topic/db_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'data/local/DB_helper.dart';

class AddNotePage extends StatefulWidget {
  bool isUpdate;
  String title;
  String desc;
  int sno;

  AddNotePage({this.isUpdate = false , this.sno = 0, this.title = "", this.desc = ""});


  @override
  State<AddNotePage> createState() => _AddNotePageState();

}

class _AddNotePageState extends State<AddNotePage> {
 // DbHelper? dbRef = DbHelper.getInstance;

  TextEditingController TitleController = TextEditingController();

  TextEditingController DescController = TextEditingController();

  String errorMsg = "";

  @override
  void initState() {
    super.initState();

    if (widget.isUpdate) {
      TitleController.text = widget.title;
      DescController.text = widget.desc;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text(widget.isUpdate? 'Update Note':'Add Note', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold))),
      ),
      body: Container(
        padding: EdgeInsets.all(11),
        width: double.infinity,
        child: Column(
          children: [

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
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () async {
                          var title = TitleController.text.trim();
                          var desc = DescController.text.trim();

                          if (title.isEmpty || desc.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Please Fill The All Required Boxes!!"),
                              ),
                            );
                            return;
                          }

                          if (widget.isUpdate) {
                            await context.read<DbProvider>().updateNote(
                              title,
                              desc,
                              widget.sno,
                            );
                          } else {
                            await context.read<DbProvider>().addNote(
                              title,
                              desc,
                            );
                          }

                          Navigator.pop(context);
                        },
                        child: Text(widget.isUpdate ? "Update Note" : "Add Note"),
                      ),
                    ),
                    SizedBox(width: 10),

                    Expanded(
                      child: OutlinedButton(
                        onPressed: (){
                          Navigator.pop(context);
                        },
                        child: Text("Cancel"),
                      ),
                    )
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
      ),
    );
  }
}