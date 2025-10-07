import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../helper/ui_helper.dart';
import '../model/message_model.dart';

class ChatPage extends StatefulWidget {
  String query;
  ChatPage({super.key,required this.query});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  List<MessageModel> chatList=[];
  DateFormat dateFormat=DateFormat.Hm();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

      chatList.add(MessageModel(message:widget.query, sendId: 0, sendAt: DateTime.now().millisecondsSinceEpoch));
    chatList.add(MessageModel(message:"Hello", sendId: 1, sendAt: DateTime.now().millisecondsSinceEpoch));
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
      backgroundColor: AppColor.mainBlack,
       body: Column(
         children: [
           Container(
             padding: EdgeInsets.all(11),
             decoration: BoxDecoration(
               color: AppColor.secondaryBlack,
             ),
             child: Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [
                 RichText(
                   text: TextSpan(
                     text: "Dig",
                     style: mTextStyle16(mColor: Colors.white),
                     children: [
                       TextSpan(
                         text: "IT",
                         style: mTextStyle22(
                           mFontWeight: FontWeight.w900,
                           mColor: Colors.amber,
                         ),
                       ),
                     ],
                   ),
                 ),
                 Row(
                   children: [
                     Image.asset("assets/icons/welcome.png",height: 20,width: 20,),
                     SizedBox(width: 5,),
                     Text("Bot",style: mTextStyle22(mColor: Colors.grey,mFontWeight: FontWeight.bold),)
                   ],
                 ),
                 Container(
                   height: 30,
                   width: 30,
                   decoration: BoxDecoration(
                     shape: BoxShape.circle,
                     color: AppColor.greyBlack,
                   ),
                   child: Center(
                     child: Icon(
                       Icons.face_unlock_sharp,
                       color: Colors.white,
                       size: 19,
                     ),
                   ),
                 ),
               ],
             ),
           ),
        Expanded(child: ListView.builder(
          itemCount:chatList.length,
          itemBuilder: (context,index){
            return chatList[index].sendId==0?userChatBot(
              chatList[index],
            ):botChatBot(
              chatList[index],
            );
          },
        )),
           TextField(
             enableSuggestions: true,
             style: mTextStyle16(mColor: Colors.grey),
             decoration: InputDecoration(
               prefixIcon: Icon(Icons.mic, color: Colors.grey),
               suffixIcon: InkWell(
                   onTap: (){
                     //Navigator.push(context, MaterialPageRoute(builder: (context)=>ChatPage(query: queryController.text,)));
                   },
                   child: Icon(Icons.send, color: Colors.grey)),
               // prefixIconConstraints: BoxConstraints(),
               fillColor: AppColor.secondaryBlack,
               filled: true,
               hintText: "Write a question!",
               hintStyle: mTextStyle16(mColor: Colors.grey),
               border: OutlineInputBorder(
                 borderSide: BorderSide.none,
                 borderRadius: BorderRadius.circular(21),
               ),
             ),
           ),
         ],
       ),
      ),
    );
  }
  Widget userChatBot(MessageModel message){
    var time=dateFormat.format(DateTime.fromMillisecondsSinceEpoch(int.parse(message.sendAt.toString())));
    return Row(
      children: [
        Container(
          width: MediaQuery.of(context).size.width*0.2,
        ),
        Flexible(
          child: Container(
            padding: EdgeInsets.all(11),
            margin: EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: AppColor.greyBlack,
              borderRadius: BorderRadius.only(topLeft: Radius.circular(21),
                  topRight: Radius.circular(21),
                  bottomLeft: Radius.circular(21),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Flexible(child: Text(message.message!,style: mTextStyle16(mColor: Colors.white),)),
                Align(
                    alignment: Alignment.bottomRight,
                    child: Text(time,style: mTextStyle10(mColor: Colors.grey),)),
              ],
            ),
          ),
        ),
      ],
    );
  }
  Widget botChatBot(MessageModel message){

    var time=dateFormat.format(DateTime.fromMillisecondsSinceEpoch(int.parse(message.sendAt.toString())));
    return Row(
      children: [
        Flexible(
          child: Container(
            padding: EdgeInsets.all(11),
            margin: EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: Colors.amber,
              borderRadius: BorderRadius.only(topLeft: Radius.circular(21),
                topRight: Radius.circular(21),
                bottomRight: Radius.circular(21),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(child: Text(message.message!,style: mTextStyle16(mColor: Colors.black),)),
                Align(
                    alignment: Alignment.bottomRight,
                    child: Text(time,style: mTextStyle10(mColor: Colors.black),)),
              ],
            ),
          ),
        ),
        Container(
          width:MediaQuery.of(context).size.width*0.2,
        ),
      ],
    );
  }
}
