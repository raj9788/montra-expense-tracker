// ignore_for_file: avoid_print

import 'dart:io';

void main() async {
  stdout.write('Enter the feature name: ');
  String? featureName = stdin.readLineSync();

  if (featureName == null || featureName.trim().isEmpty) {
    print('Feature name cannot be empty.');
    exit(1);
  }

  final featureDir = Directory('lib/features/$featureName');

  // Create main feature folder
  if (!featureDir.existsSync()) {
    featureDir.createSync(recursive: true);
    print('Created: ${featureDir.path}');
  } else {
    print('Folder already exists: ${featureDir.path}');
  }

  // Define structure
  final structure = {
    'data': ['datasources', 'models', 'repositories'],
    'domain': ['entities', 'repositories', 'usecases'],
    'presentation': ['bloc', 'pages', 'widgets'],
  };

  // Create folders and subfolders
  structure.forEach((mainFolder, subfolders) {
    final mainDir = Directory('${featureDir.path}/$mainFolder');
    if (!mainDir.existsSync()) {
      mainDir.createSync(recursive: true);
      print('Created: ${mainDir.path}');
    }

    for (var subfolder in subfolders) {
      final subDir = Directory('${mainDir.path}/$subfolder');
      if (!subDir.existsSync()) {
        subDir.createSync(recursive: true);
        print('Created: ${subDir.path}');
      }
    }
  });

  print('✅ Feature structure created successfully!');
}
