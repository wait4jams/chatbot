import 'package:chat_bot/app_constant/app_constant.dart';
import 'package:chat_bot/helper/ui_helper.dart';
import 'package:flutter/material.dart';

import 'chat_page.dart';

class InitialPage extends StatefulWidget {
  const InitialPage({super.key});

  @override
  State<InitialPage> createState() => _InitialPageState();
}

class _InitialPageState extends State<InitialPage> {
  TextEditingController queryController=TextEditingController();
  int selectedIndex=0;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColor.mainBlack,
        body: Padding(
          padding: const EdgeInsets.all(11.0),
          child: Column(
            children: [
              Row(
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
              SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.message_outlined,
                        color: Colors.white,
                        size: 19,
                      ),
                      RichText(
                        text: TextSpan(
                          text: "New Chat",
                          style: mTextStyle12(mColor: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(Icons.history, color: Colors.grey, size: 19),
                      RichText(
                        text: TextSpan(
                          text: "History",
                          style: mTextStyle12(mColor: Colors.grey),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 14),
              TextField(
                controller:queryController ,
                onEditingComplete: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>ChatPage(query: queryController.text,)));
                },
                onSubmitted: (value){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>ChatPage(query: value,)));
                },
                style: mTextStyle16(mColor: Colors.grey),
                maxLines: 5,
                minLines: 5,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.mic, color: Colors.grey),
                  suffixIcon: InkWell(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>ChatPage(query: queryController.text,)));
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
              SizedBox(height: 14),
              SizedBox(
                height: 40,
                child: ListView.builder(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemCount:AppConstant.defaultQues.length,
                  itemBuilder: (_, index) {
                    return InkWell(
                      onTap: (){
                        selectedIndex=index;
                        setState(() {

                        });
                      },
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal: 5.5),
                        padding: EdgeInsets.symmetric(horizontal: 11),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(7),
                          border: index==selectedIndex?Border.all(color: Colors.amber, width: 1):Border.all( width: 0),
                        ),
                        child: Center(
                          child: Text(
                            AppConstant.defaultQues[index]["title"],
                            style: mTextStyle16(
                              mColor: index==selectedIndex?Colors.amber:Colors.grey,
                              mFontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 14),
              Expanded(
                child: GridView.builder(
                  itemCount: AppConstant.defaultQues[selectedIndex]["ques"].length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 5,
                    crossAxisSpacing: 5
                  ),
                  itemBuilder:(_,index){
                    Map<String,dynamic> currItem=AppConstant.defaultQues[selectedIndex]["ques"][index];
                    return InkWell(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>ChatPage(query: currItem["ques"],)));
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 11),
                        decoration: BoxDecoration(
                          color: AppColor.secondaryBlack,
                          borderRadius: BorderRadius.circular(21)
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                           Expanded(
                             child:  Align(
                               alignment: Alignment.bottomLeft,
                               child: Container(
                                 margin: EdgeInsets.symmetric(vertical: 16),
                                 height: 50,
                                 width: 50,
                                 decoration: BoxDecoration(
                                   shape: BoxShape.circle,
                                   color:currItem["color"],
                                 ),
                                 child: Center(
                                   child: Icon(
                                     currItem["icon"],
                                     color: Colors.white,
                                     size: 25,
                                   ),
                                 ),
                               ),
                             ),
                           ),
                            // SizedBox(height: 16,),
                            Expanded(child: Text(currItem["ques"],style: mTextStyle16(mFontWeight: FontWeight.bold,mColor: Colors.white),))
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
