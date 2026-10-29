import '../../domain/models/group_chat.dart';
import '../service/database/app_database.dart';

extension GroupChatRowMapper on GroupChatRow {
  GroupChat toDomain() {
    return GroupChat(
      chatId: chatId,
      name: name,
    );
  }
}