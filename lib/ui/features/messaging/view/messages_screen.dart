import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../data/repositories/meeting_repository.dart';
import '../../../../domain/models/conversation.dart';
import '../../../../domain/models/message.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/themes/app_sizes.dart';
import '../../../core/themes/app_spacing.dart';
import '../../../core/widgets/error_dialog.dart';
import '../../meeting/view/meeting_screen.dart';
import '../../meeting/view_models/meeting_view_model.dart';
import '../view_models/messages_view_model.dart';
import 'message_bubble.dart';
import 'message_input.dart';

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key, required this.viewModel});

  final MessagesViewModel viewModel;

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  static const int maxMessageLength = 10000;

  final TextEditingController _messageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    widget.viewModel.markAsRead();
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _startCall() {
    final conversation = widget.viewModel.conversation;
    final meetingRepository = context.read<MeetingRepository>();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MeetingScreen(
          viewModel: MeetingViewModel(meetingRepository),
          username: conversation.name!,
          peerId: conversation.destinationId,
        ),
      ),
    );
  }

  Future<void> _sendMessage() async {
    final l10n = AppLocalizations.of(context);
    final text = _messageController.text.trim();

    if (text.isEmpty) {
      await showErrorDialog(context, l10n.messageEmptyError);
      return;
    }
    if (text.length > maxMessageLength) {
      await showErrorDialog(context, l10n.messageTooLongError);
      return;
    }

    _messageController.clear();
    await widget.viewModel.send(text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final conversation = widget.viewModel.conversation;
    final isPrivate = conversation.type == ConversationType.private;

    return Scaffold(
      appBar: AppBar(
        actionsPadding: const EdgeInsets.all(AppSpacing.small),
        title: Text(conversation.name ?? conversation.destinationId),
        actions: [
          if (isPrivate)
            IconButton(
              onPressed: _startCall,
              icon: const Icon(Icons.call, size: AppSizes.iconLarge),
              tooltip: l10n.callTooltip,
            ),
        ],
      ),
      body: Column(
        children: [
          Expanded(child: _MessageList(viewModel: widget.viewModel)),
          MessageInput(
            controller: _messageController,
            maxLength: maxMessageLength,
            onSend: _sendMessage,
          ),
        ],
      ),
    );
  }
}

class _MessageList extends StatelessWidget {
  const _MessageList({required this.viewModel});

  final MessagesViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return StreamBuilder<List<Message>>(
      stream: viewModel.messages,
      builder: (context, snapshot) {
        final messages = snapshot.data;

        if (messages == null) {
          return const Center(child: CircularProgressIndicator());
        }
        if (messages.isEmpty) {
          return Center(child: Text(l10n.noMessagesYet));
        }

        return ListView.builder(
          reverse: true,
          padding: const EdgeInsets.all(AppSpacing.medium),
          itemCount: messages.length,
          itemBuilder: (context, index) {
            final message = messages[index];

            return MessageBubble(
              message: message,
              isMine: message.senderId == viewModel.currentUserId,
            );
          },
        );
      },
    );
  }
}
