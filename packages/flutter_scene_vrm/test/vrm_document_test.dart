import 'dart:io';

import 'package:flutter_scene_vrm/flutter_scene_vrm.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('reads official VRM 1.0 avatar metadata and expression binds', () {
    final bytes = File(
      '../../test_assets/vrm/'
      'VRM1_Constraint_Twist_Sample.vrm',
    ).readAsBytesSync();
    final document = VrmDocument.fromGlbBytes(bytes);

    expect(document.meta.name, isNotEmpty);
    expect(document.meta.authors.single, contains('pixiv'));
    expect(document.meta.copyrightInformation, '(c) 2022 pixiv Inc.');
    expect(document.meta.avatarPermission, 'everyone');
    expect(document.meta.commercialUsage, 'corporation');
    expect(document.meta.creditNotation, 'unnecessary');
    expect(document.meta.allowRedistribution, isTrue);
    expect(document.meta.modification, 'allowModificationRedistribution');
    expect(document.meta.licenseUrl, 'https://vrm.dev/licenses/1.0/');
    expect(document.meta.otherLicenseUrl, isNull);
    expect(document.humanoidBones.length, greaterThan(40));
    expect(document.expressions.length, greaterThanOrEqualTo(17));
    expect(document.expressions['happy']!.morphTargetBinds.single.node, 1);
    expect(document.expressions['happy']!.morphTargetBinds.single.index, 3);
    expect(document.expressions['blink']!.morphTargetBinds.single.index, 12);
    expect(document.hasMToon, isTrue);
    expect(document.hasSpringBone, isTrue);
    expect(document.hasNodeConstraint, isTrue);
  });
}
