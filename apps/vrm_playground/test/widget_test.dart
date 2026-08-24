import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_scene_vrm_playground/main.dart';

void main() {
  test('app entry widget can be constructed', () {
    expect(const VrmLabApp(), isA<StatelessWidget>());
  });
}
