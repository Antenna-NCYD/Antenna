import 'package:flutter/material.dart';

import '../../../../domain/models/contact.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/themes/app_spacing.dart';

class GroupSelection {
  const GroupSelection(this.name, this.peerIds);

  final String name;
  final Set<String> peerIds;
}

class GroupDialog extends StatefulWidget {
  const GroupDialog({
    super.key,
    required this.contacts,
    required this.shouldAskName,
  });

  final List<Contact> contacts;
  final bool shouldAskName;

  @override
  State<GroupDialog> createState() => _GroupDialogState();
}

class _GroupDialogState extends State<GroupDialog> {
  final _nameController = TextEditingController();
  final _selected = <String>{};

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  bool get _canSubmit =>
      _selected.isNotEmpty &&
      (!widget.shouldAskName || _nameController.text.trim().isNotEmpty);

  void _refresh(String _) => setState(() {});

  void _cancel() => Navigator.pop(context);

  void _submit() {
    Navigator.pop(
      context,
      GroupSelection(_nameController.text.trim(), _selected),
    );
  }

  void _toggle(String peerId, bool? checked) {
    setState(() {
      if (checked == true) {
        _selected.add(peerId);
      } else {
        _selected.remove(peerId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AlertDialog(
      title: Text(widget.shouldAskName ? l10n.newGroupTooltip : l10n.addPeople),
      content: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.shouldAskName)
              TextField(
                controller: _nameController,
                onChanged: _refresh,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  labelText: l10n.groupName,
                ),
              ),
            if (widget.contacts.isEmpty)
              Padding(
                padding: const EdgeInsets.all(AppSpacing.medium),
                child: Text(l10n.noContactsYet),
              ),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final contact in widget.contacts)
                    CheckboxListTile(
                      title: Text(contact.displayName),
                      value: _selected.contains(contact.peerId),
                      onChanged: (checked) => _toggle(contact.peerId, checked),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: _cancel, child: Text(l10n.cancel)),
        TextButton(
          onPressed: _canSubmit ? _submit : null,
          child: Text(widget.shouldAskName ? l10n.create : l10n.add),
        ),
      ],
    );
  }
}
