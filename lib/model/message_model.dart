class MessageModel{
  String?message;
  int?sendId;//0->user,1->bot
  int? sendAt;
  MessageModel({required this.message,required this.sendId,required this.sendAt});
}