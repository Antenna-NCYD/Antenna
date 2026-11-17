import 'package:antenna/domain/models/message.dart';
import 'package:antenna/ui/features/messaging/view_models/messages_vm.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../data/repositories/meeting_repository.dart';
import '../../../../domain/models/conversation.dart';
import '../../meeting/view/meeting.dart';
import '../../meeting/view_model/meeting_vm.dart';

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key, required this.viewModel});
  final MessagesViewModel viewModel;

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  static const int maxMessageLength = 10000;

  final TextEditingController messageController = TextEditingController();

  @override
  void dispose() {
    messageController.dispose();
    super.dispose();
  }

  MaterialPageRoute<dynamic> _createMeeting(String name, String peerId) {
    return MaterialPageRoute(
      builder: (context) {
        MeetingViewModel meetingVM = MeetingViewModel(
          context.read<MeetingRepository>(),
        );
        return Meeting(
          meetingViewModel: meetingVM,
          username: name,
          peerId: peerId,
        );
      },
    );
  }

  Future<void> showError(String message) async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          content: Text(message, textAlign: TextAlign.center),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.resolveWith<Color?>((
                  states,
                ) {
                  if (states.contains(WidgetState.hovered)) {
                    return const Color(0xFF008940);
                  }
                  return Colors.transparent;
                }),
                foregroundColor: WidgetStateProperty.resolveWith<Color?>((
                  states,
                ) {
                  if (states.contains(WidgetState.hovered)) return Colors.white;
                  return Colors.blue;
                }),
              ),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Future<void> sendMessage() async {
    final text = messageController.text.trim();

    if (text.isEmpty) {
      await showError("Message can't be empty");
      return;
    }
    if (text.length > maxMessageLength) {
      await showError('Message is too long');
      return;
    }

    messageController.clear();
    await widget.viewModel.send(text);
  }

  @override
  Widget build(BuildContext context) {
    final conversation = widget.viewModel.conversation;
    return Scaffold(
      appBar: AppBar(
        actionsPadding: const EdgeInsets.all(8),
        title: Text(conversation.name ?? conversation.destinationId),
        actions: [
          ?conversation.type == ConversationType.private
              ? IconButton(
                  onPressed: () {
                    if (conversation.type == ConversationType.private) {
                      Navigator.push(
                        context,
                        _createMeeting(
                          conversation.name ?? conversation.destinationId,
                          conversation.destinationId,
                        ),
                      );
                    }
                  },
                  icon: const Icon(Icons.call, size: 28),
                  tooltip: 'Call',
                )
              : null,
        ],
      ),
      body: Column(
        children: [
          Expanded(child: buildMessages()),
          buildTextField(),
        ],
      ),
    );
  }

  Widget buildMessages() {
    return StreamBuilder<List<Message>>(
      stream: widget.viewModel.messages,
      builder: (context, snapshot) {
        final messages = snapshot.data;

        if (messages == null) {
          return const Center(child: CircularProgressIndicator());
        }
        if (messages.isEmpty) {
          return const Center(child: Text('No message yet'));
        }

        return ListView.builder(
          reverse: true,
          padding: const EdgeInsets.all(16),
          itemCount: messages.length,
          itemBuilder: (context, index) => buildMessage(messages[index]),
        );
      },
    );
  }

  Widget buildMessage(Message message) {
    final isMine = message.senderId == widget.viewModel.currentUserId;
    final isFailed = message.status == MessageStatus.failed;

    return Align(
      alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isMine ? Colors.blue : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: SelectableText(
                message.content,
                style: TextStyle(color: isMine ? Colors.white : Colors.black),
              ),
            ),
            if (isFailed) ...[
              const SizedBox(width: 8),
              IconButton(
                onPressed: () => widget.viewModel.retry(message),
                icon: const Icon(Icons.refresh, size: 16, color: Colors.white),
                tooltip: 'Retry',
                visualDensity: VisualDensity.compact,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget buildTextField() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: messageController,
                maxLength: maxMessageLength,
                minLines: 1,
                maxLines: 5,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => sendMessage(),
                decoration: const InputDecoration(
                  hintText: 'Write your message...',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            IconButton(
              onPressed: sendMessage,
              icon: const Icon(Icons.send),
              tooltip: 'Envoyer',
            ),
          ],
        ),
      ),
    );
  }
}
