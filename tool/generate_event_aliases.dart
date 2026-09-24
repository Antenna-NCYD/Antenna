import 'dart:io';

// Crée les noms courts comme StartCallCommand à partir du code de FRB
// Évite les noms longs comme AntennaDomainCommand_StartCall dans le code Flutter
// À lancer après FRB et build_runner quand une commande ou un événement Rust change
void main() {
  generate(
    input: 'lib/data/rust/api/antenna_domain_event.dart',
    output: 'lib/domain/models/antenna_events.g.dart',
    type: 'AntennaDomainEvent',
    suffix: 'Event',
  );
  generate(
    input: 'lib/data/rust/api/antenna_domain_command.dart',
    output: 'lib/domain/models/antenna_commands.g.dart',
    type: 'AntennaDomainCommand',
    suffix: 'Command',
  );
}

void generate({
  required String input,
  required String output,
  required String type,
  required String suffix,
}) {
  final names =
      RegExp('=\\s*${type}_(\\w+);')
          .allMatches(File(input).readAsStringSync())
          .map((match) => match.group(1)!)
          .toList()
        ..sort();

  final lines = [
    "import '../../${input.replaceFirst('lib/', '')}';",
    '',
    for (final name in names) 'typedef $name$suffix = ${type}_$name;',
  ];

  File(output).writeAsStringSync('${lines.join('\n')}\n');
}
