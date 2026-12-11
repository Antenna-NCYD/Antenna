import 'package:flutter/material.dart';

import '../../../../domain/models/contact.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../extension/l10n_context.dart';
import '../../../core/themes/app_sizes.dart';
import '../../../core/themes/app_spacing.dart';
import '../../../core/themes/surface_colors.dart';
import '../../../core/widgets/default_avatar.dart';
import '../../../core/widgets/single_line_text.dart';
import '../../../../utils/widgets/soft_input_decoration.dart';

typedef GroupSelection = ({String name, Set<String> peerIds});

Future<GroupSelection?> showCreateGroup(
  BuildContext context, {
  required Future<List<Contact>> contacts,
}) async {
  final l10n = context.l10n;
  final picked = await _showPicker(
    context,
    child: _ContactPicker(
      title: l10n.newGroupTooltip,
      submitLabel: l10n.create,
      submitLabelWithCount: l10n.createWithCount,
      contacts: contacts,
      asksName: true,
    ),
  );

  return picked == null ? null : (name: picked.name, peerIds: picked.peerIds);
}

Future<Set<String>?> showAddPeople(
  BuildContext context, {
  required Future<List<Contact>> contacts,
}) async {
  final l10n = context.l10n;
  final picked = await _showPicker(
    context,
    child: _ContactPicker(
      title: l10n.addPeople,
      submitLabel: l10n.add,
      submitLabelWithCount: (_) => l10n.add,
      contacts: contacts,
      asksName: false,
    ),
  );

  return picked?.peerIds;
}

/// The dialog resizes itself above the keyboard, so no bottom sheet is needed.
Future<_Picked?> _showPicker(BuildContext context, {required Widget child}) {
  return showDialog<_Picked>(
    context: context,
    builder: (_) => Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppLayout.dialogWidth),
        child: child,
      ),
    ),
  );
}

class _Picked {
  const _Picked(this.name, this.peerIds);

  final String name;
  final Set<String> peerIds;
}

class _ContactPicker extends StatelessWidget {
  const _ContactPicker({
    required this.title,
    required this.submitLabel,
    required this.submitLabelWithCount,
    required this.contacts,
    required this.asksName,
  });

  final String title;
  final String submitLabel;
  final String Function(int count) submitLabelWithCount;
  final Future<List<Contact>> contacts;
  final bool asksName;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Contact>>(
      future: contacts,
      builder: (context, snapshot) {
        final loaded = snapshot.data;
        if (loaded == null) {
          return const Padding(
            padding: EdgeInsets.all(AppSpacing.large),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        return _ContactPickerForm(
          title: title,
          submitLabel: submitLabel,
          submitLabelWithCount: submitLabelWithCount,
          contacts: loaded,
          asksName: asksName,
        );
      },
    );
  }
}

class _ContactPickerForm extends StatefulWidget {
  const _ContactPickerForm({
    required this.title,
    required this.submitLabel,
    required this.submitLabelWithCount,
    required this.contacts,
    required this.asksName,
  });

  final String title;
  final String submitLabel;
  final String Function(int count) submitLabelWithCount;
  final List<Contact> contacts;
  final bool asksName;

  @override
  State<_ContactPickerForm> createState() => _ContactPickerFormState();
}

class _ContactPickerFormState extends State<_ContactPickerForm> {
  final _nameController = TextEditingController();
  final _searchController = TextEditingController();
  final _selected = <String>{};

  @override
  void dispose() {
    _nameController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  bool get _canSubmit =>
      _selected.isNotEmpty &&
      (!widget.asksName || _nameController.text.trim().isNotEmpty);

  Iterable<Contact> get _visibleContacts {
    final query = _searchController.text.trim().toLowerCase();
    return widget.contacts.where(
      (contact) => contact.displayName.toLowerCase().contains(query),
    );
  }

  void _submit() =>
      Navigator.pop(context, _Picked(_nameController.text.trim(), _selected));

  void _toggle(String peerId) {
    setState(() {
      if (!_selected.remove(peerId)) _selected.add(peerId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight:
            MediaQuery.sizeOf(context).height * AppLayout.formMaxHeightFactor,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _header(context, l10n),
          Flexible(child: _contactList(context, l10n)),
          _actions(l10n),
        ],
      ),
    );
  }

  Widget _header(BuildContext context, AppLocalizations l10n) {
    final selectedContacts = widget.contacts.where(
      (contact) => _selected.contains(contact.peerId),
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.medium,
        AppSpacing.medium,
        AppSpacing.medium,
        AppSpacing.small,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.compact,
        children: [
          Text(widget.title, style: Theme.of(context).textTheme.titleLarge),
          if (widget.asksName)
            TextField(
              controller: _nameController,
              autofocus: true,
              onChanged: (_) => setState(() {}),
              textCapitalization: TextCapitalization.sentences,
              decoration: softInputDecoration(
                context,
                hint: l10n.groupName,
                icon: Icons.group_outlined,
              ),
            ),
          if (widget.contacts.isNotEmpty)
            TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: softInputDecoration(
                context,
                hint: l10n.searchPeopleHint,
                icon: Icons.search,
              ),
            ),
          if (_selected.isNotEmpty)
            ConstrainedBox(
              constraints: const BoxConstraints(
                maxHeight: AppLayout.selectedChipsMaxHeight,
              ),
              child: SingleChildScrollView(
                child: Wrap(
                  spacing: AppSpacing.small,
                  runSpacing: AppSpacing.small,
                  children: [
                    for (final contact in selectedContacts)
                      _SelectedChip(
                        contact: contact,
                        onDeleted: () => _toggle(contact.peerId),
                      ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _contactList(BuildContext context, AppLocalizations l10n) {
    if (widget.contacts.isEmpty) {
      final theme = Theme.of(context);

      return Padding(
        padding: const EdgeInsets.all(AppSpacing.large),
        child: Text(
          l10n.noContactsYet,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      );
    }

    return ListView(
      shrinkWrap: true,
      children: [
        for (final contact in _visibleContacts)
          _ContactRow(
            contact: contact,
            selected: _selected.contains(contact.peerId),
            onTap: () => _toggle(contact.peerId),
          ),
      ],
    );
  }

  Widget _actions(AppLocalizations l10n) {
    final label = _selected.isEmpty
        ? widget.submitLabel
        : widget.submitLabelWithCount(_selected.length);

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.medium),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        spacing: AppSpacing.small,
        children: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: _canSubmit ? _submit : null,
            child: Text(label),
          ),
        ],
      ),
    );
  }
}

class _SelectedChip extends StatelessWidget {
  const _SelectedChip({required this.contact, required this.onDeleted});

  final Contact contact;
  final VoidCallback onDeleted;

  @override
  Widget build(BuildContext context) {
    return InputChip(
      visualDensity: VisualDensity.compact,
      avatar: DefaultAvatar(
        name: contact.displayName,
        id: contact.peerId,
        radius: AppSizes.avatarSmall,
      ),
      label: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppLayout.chipLabelMaxWidth,
        ),
        child: SingleLineText(contact.displayName),
      ),
      onDeleted: onDeleted,
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({
    required this.contact,
    required this.selected,
    required this.onTap,
  });

  final Contact contact;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      value: selected,
      onChanged: (_) => onTap(),
      selected: selected,
      selectedTileColor: context.softSurface,
      dense: true,
      controlAffinity: ListTileControlAffinity.trailing,
      contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.medium),
      secondary: DefaultAvatar(
        name: contact.displayName,
        id: contact.peerId,
        radius: AppSizes.avatarMedium,
      ),
      title: SingleLineText(contact.displayName),
    );
  }
}
