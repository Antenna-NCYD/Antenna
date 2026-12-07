import 'package:flutter/material.dart';

import '../../../../data/service/webrtc_service.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/themes/app_colors.dart';
import '../../../core/themes/app_sizes.dart';
import '../../../core/themes/app_spacing.dart';
import '../../../core/themes/app_text_styles.dart';
import '../view_models/meeting_view_model.dart';
import 'call_button.dart';

class MeetingScreen extends StatefulWidget {
  const MeetingScreen({
    super.key,
    required this.viewModel,
    required this.username,
    required this.peerId,
    this.isIncoming = false,
  });

  final MeetingViewModel viewModel;
  final String username;
  final String peerId;
  final bool isIncoming;

  @override
  State<MeetingScreen> createState() => _MeetingScreenState();
}

class _MeetingScreenState extends State<MeetingScreen> {
  bool _isEndingCall = false;

  @override
  void initState() {
    super.initState();
    if (!widget.isIncoming) {
      widget.viewModel.startCall(widget.peerId);
    }
  }

  @override
  void dispose() {
    super.dispose();
    widget.viewModel.endCall();
  }

  void _popOnceWhenEnded(CallState state) {
    if (state != CallState.ended || _isEndingCall) return;

    _isEndingCall = true;
    WidgetsBinding.instance.addPostFrameCallback(_popIfMounted);
  }

  void _popIfMounted(Duration _) {
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return StreamBuilder<CallState>(
      stream: widget.viewModel.callState,
      builder: (context, snapshot) {
        final state =
            snapshot.data ??
            (widget.isIncoming ? CallState.ringing : CallState.calling);

        _popOnceWhenEnded(state);

        final titleStyle = Theme.of(context).appBarTheme.titleTextStyle;

        return Scaffold(
          backgroundColor: AppColors.callBackground,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.white,
            iconTheme: const IconThemeData(color: Colors.white),
            titleTextStyle: titleStyle?.copyWith(color: Colors.white),
            title: Text(l10n.callPageTitle),
          ),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const _CallerAvatar(),
                const SizedBox(height: AppSpacing.large),
                Text(widget.username, style: AppTextStyles.callUsername),
                const SizedBox(height: AppSpacing.small),
                Text(_statusText(state, l10n), style: AppTextStyles.callStatus),
                const SizedBox(height: AppSpacing.extraLarge),
                _CallActions(
                  isRinging: state == CallState.ringing,
                  onAccept: widget.viewModel.acceptCall,
                  onEnd: widget.viewModel.endCall,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String _statusText(CallState state, AppLocalizations l10n) {
    return switch (state) {
      CallState.calling => l10n.callCallingStatus,
      CallState.ringing => l10n.callIncomingStatus,
      CallState.accepted => l10n.callConnectedStatus,
      CallState.ended => l10n.callEndedStatus,
    };
  }
}

class _CallerAvatar extends StatelessWidget {
  const _CallerAvatar();

  @override
  Widget build(BuildContext context) {
    return const CircleAvatar(
      radius: AppSizes.avatarRadiusLarge,
      backgroundColor: AppColors.callAvatarBackground,
      child: Icon(
        Icons.person,
        size: AppSizes.iconCallAvatar,
        color: AppColors.callAvatarIcon,
      ),
    );
  }
}

class _CallActions extends StatelessWidget {
  const _CallActions({
    required this.isRinging,
    required this.onAccept,
    required this.onEnd,
  });

  final bool isRinging;
  final VoidCallback onAccept;
  final VoidCallback onEnd;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: AppSpacing.large,
      children: [
        if (isRinging)
          CallButton(
            icon: Icons.call,
            color: AppColors.callAccept,
            tooltip: l10n.acceptCallTooltip,
            onPressed: onAccept,
          ),
        CallButton(
          icon: Icons.call_end_rounded,
          color: AppColors.callEnd,
          tooltip: l10n.endCallTooltip,
          onPressed: onEnd,
        ),
      ],
    );
  }
}
