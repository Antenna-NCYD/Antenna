import 'package:flutter/material.dart';

import 'package:antenna/domain/models/chat_message.dart';
import 'package:antenna/ui/features/messaging/view_models/messages_vm.dart';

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
  void initState() {
    super.initState();

    widget.viewModel.addListener(updateScreen);
    widget.viewModel.loadMessages();
  }

  @override
  void dispose() {
    widget.viewModel.removeListener(updateScreen);
    widget.viewModel.dispose();

    messageController.dispose();

    super.dispose();
  }

  void updateScreen() {
    if (!mounted) {
      return;
    }

    setState(() {});
  }

  Future<void> showError(String message) async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          content: Text(message, textAlign: TextAlign.center),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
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
                  if (states.contains(WidgetState.hovered)) {
                    return Colors.white;
                  }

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
    final nonSendMessage = messageController.text;

    if (text.isEmpty) {
      await showError("Message can't be empty");
      return;
    }

    if (text.length > maxMessageLength) {
      await showError("Message is too long");
      return;
    }

    final sent = await widget.viewModel.sendMessage(text);

    if (!mounted) {
      return;
    }

    if (sent) {
      if (messageController.text == nonSendMessage) {
        messageController.clear();
      }
    } else {
      await showError('Unable to send message. Try again!');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.viewModel.contactName)),
      body: Column(
        children: [
          Expanded(child: buildMessages()),
          buildTextField(),
        ],
      ),
    );
  }

  Widget buildMessages() {
    if (widget.viewModel.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final error = widget.viewModel.errorMessage;

    if (error != null && widget.viewModel.messages.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(error),
            TextButton(
              onPressed: widget.viewModel.loadMessages,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (widget.viewModel.messages.isEmpty) {
      return const Center(child: Text('No message yet'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: widget.viewModel.messages.length,
      itemBuilder: (context, index) {
        final message = widget.viewModel.messages[index];
        return buildMessage(message);
      },
    );
  }

  Widget buildMessage(ChatMessage message) {
    final isMine = message.senderId == widget.viewModel.currentUserId;

    return Align(
      alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isMine ? Colors.blue : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(12),
        ),
        child: SelectableText(
          message.content,
          style: TextStyle(color: isMine ? Colors.white : Colors.black),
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

                maxLines: 5,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.send,

                onEditingComplete: () {},
                onSubmitted: (_) async {
                  if (widget.viewModel.isSending) {
                    return;
                  }

                  await sendMessage();
                },
                decoration: const InputDecoration(
                  hintText: 'Write your message...',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            IconButton(
              onPressed: widget.viewModel.isSending ? null : sendMessage,
              icon: const Icon(Icons.send),
              tooltip: 'Envoyer',
            ),
          ],
        ),
      ),
    );
  }
}
