class SupportChatMessage {
  int? senderId;
  int? chatId;
  String? type;
  String? message;
  String? createdAt;
  SupportChatMessage();
  SupportChatMessage.fromJson(Map data)
      : senderId = data['sender_id'],
        chatId = data['support_chat_id'],
        type = data['type'],
        message = data['message'],
        createdAt = data['created_at'];
}
