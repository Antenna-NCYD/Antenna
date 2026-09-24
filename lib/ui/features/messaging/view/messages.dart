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
    messageController.dispose();

    super.dispose();
  }

  void updateScreen() {
    if (!mounted) {
      return;
    }

    setState(() {});
  }

  void showError(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> sendMessage() async {
    final text = messageController.text.trim();

    if (text.isEmpty) {
      showError("Message can't be empty");
      return;
    }

    if (text.length > 500) {
      showError("Message is too long");
      return;
    }

    await widget.viewModel.sendMessage(text);
    messageController.clear();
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
        child: Text(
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
                decoration: const InputDecoration(
                  hintText: 'Write your message...',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            IconButton(onPressed: sendMessage, icon: const Icon(Icons.send)),
          ],
        ),
      ),
    );
  }
}
