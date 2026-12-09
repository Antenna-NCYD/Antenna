import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../data/repositories/meeting_repository.dart';
import '../../../core/l10n_context.dart';
import '../../../core/platform.dart';
import '../../../core/themes/app_sizes.dart';
import '../../../core/themes/app_spacing.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_dialog.dart';
import '../../../core/widgets/go_back_on_escape.dart';
import '../../../core/widgets/initial_avatar.dart';
import '../../../core/widgets/single_line_text.dart';
import '../../meeting/view/meeting_screen.dart';
import '../../meeting/view_models/meeting_view_model.dart';
import '../view_models/message_series.dart';
import '../view_models/messages_view_model.dart';
import 'conversation_drawer.dart';
import 'date_separator.dart';
import 'leave_conversation_dialog.dart';
import 'message_input.dart';
import 'message_series_view.dart';

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({
    super.key,
    required this.viewModel,
    required this.onLeave,
    required this.onClose,
    this.onAddPeople,
  });

  final MessagesViewModel viewModel;
  final VoidCallback onLeave;
  final VoidCallback onClose;
  final VoidCallback? onAddPeople;

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  final TextEditingController _messageController = TextEditingController();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void _openParticipants() => _scaffoldKey.currentState?.openEndDrawer();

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
          username: widget.viewModel.conversationName,
          peerId: conversation.destinationId,
        ),
      ),
    );
  }

  Future<void> _leave() async {
    final confirmed = await confirmLeaveConversation(
      context,
      widget.viewModel.conversation,
    );
    if (confirmed) widget.onLeave();
  }

  Future<void> _sendMessage() async {
    final l10n = context.l10n;
    final text = _messageController.text.trim();

    if (text.isEmpty) return;
    if (text.length > MessagesViewModel.maxMessageLength) {
      await showErrorDialog(context, l10n.messageTooLongError);
      return;
    }

    _messageController.clear();
    await widget.viewModel.send(text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return GoBackOnEscape(
      onEscape: widget.onClose,
      child: Scaffold(
        key: _scaffoldKey,
        endDrawerEnableOpenDragGesture: !isDesktop,
        endDrawer: ConversationDrawer(
          viewModel: widget.viewModel,
          onAddPeople: widget.onAddPeople,
          onLeave: _leave,
        ),
        appBar: AppBar(
          titleSpacing: Navigator.canPop(context) ? 0 : AppSpacing.medium,
          title: Row(
            children: [
              InitialAvatar(
                name: widget.viewModel.conversationName,
                id: widget.viewModel.conversation.destinationId,
                radius: AppSizes.avatarDefault,
              ),
              const SizedBox(width: AppSpacing.compact),
              Expanded(
                child: SingleLineText(widget.viewModel.conversationName),
              ),
            ],
          ),
          actions: [
            if (widget.viewModel.conversation.isPrivate)
              IconButton(
                onPressed: _startCall,
                icon: const Icon(Icons.call_outlined),
                tooltip: l10n.callTooltip,
              ),
            IconButton(
              onPressed: _openParticipants,
              icon: const Icon(Icons.info_outline),
              tooltip: l10n.detailsTooltip,
            ),
          ],
        ),
        body: Column(
          children: [
            Expanded(child: _MessageList(viewModel: widget.viewModel)),
            MessageInput(
              controller: _messageController,
              maxLength: MessagesViewModel.maxMessageLength,
              onSend: _sendMessage,
            ),
          ],
        ),
      ),
    );
  }
}

class _MessageList extends StatelessWidget {
  const _MessageList({required this.viewModel});

  final MessagesViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return StreamBuilder<List<MessageSeries>>(
      stream: viewModel.series,
      builder: (context, snapshot) {
        final series = snapshot.data;

        if (series == null) {
          return const Center(child: CircularProgressIndicator());
        }
        if (series.isEmpty) {
          return EmptyState(
            leading: InitialAvatar(
              name: viewModel.conversationName,
              id: viewModel.conversation.destinationId,
              radius: AppSizes.avatarLarge,
            ),
            title: viewModel.conversationName,
            hint: l10n.noMessagesYet,
          );
        }

        return ListView.builder(
          reverse: true,
          padding: const EdgeInsets.all(AppSpacing.medium),
          itemCount: series.length,
          itemBuilder: (context, index) {
            final current = series[index];

            return Column(
              children: [
                if (current.startsDay)
                  DateSeparator(date: current.messages.first.sentAt),
                MessageSeriesView(
                  series: current,
                  senderName: current.senderName ?? l10n.unknownParticipant,
                  isGroup: viewModel.conversation.isGroup,
                ),
              ],
            );
          },
        );
      },
    );
  }
}
