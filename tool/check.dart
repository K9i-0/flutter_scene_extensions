import 'dart:io';

const packageDirectories = [
  'packages/flutter_scene_vrm',
  'apps/vrm_playground',
  'apps/island_playground',
];

Future<void> main(List<String> arguments) async {
  final build = arguments.contains('--build');
  await _run('dart', [
    'format',
    '--output=none',
    '--set-exit-if-changed',
    'packages',
    'apps',
    'tool',
  ]);
  for (final directory in packageDirectories) {
    await _run('flutter', ['analyze'], directory: directory);
    await _run('flutter', ['test'], directory: directory);
  }
  if (build) {
    await _run('flutter', [
      'build',
      'macos',
      '--debug',
    ], directory: 'apps/vrm_playground');
    await _run('flutter', [
      'build',
      'apk',
      '--debug',
    ], directory: 'apps/vrm_playground');
    await _run('flutter', [
      'build',
      'ios',
      '--no-codesign',
      '--debug',
    ], directory: 'apps/vrm_playground');
    await _run('flutter', [
      'build',
      'macos',
      '--debug',
    ], directory: 'apps/island_playground');
    await _run('flutter', [
      'build',
      'web',
      '--release',
    ], directory: 'apps/island_playground');
    await _run('flutter', [
      'build',
      'apk',
      '--debug',
    ], directory: 'apps/island_playground');
    await _run('flutter', [
      'build',
      'ios',
      '--simulator',
      '--debug',
    ], directory: 'apps/island_playground');
  }
}

Future<void> _run(
  String executable,
  List<String> arguments, {
  String? directory,
}) async {
  stdout.writeln(
    '\n> ${[executable, ...arguments].join(' ')}${directory == null ? '' : '  ($directory)'}',
  );
  final process = await Process.start(
    executable,
    arguments,
    workingDirectory: directory,
    mode: ProcessStartMode.inheritStdio,
  );
  final exitCode = await process.exitCode;
  if (exitCode != 0) {
    stderr.writeln('Command failed with exit code $exitCode.');
    exit(exitCode);
  }
}
