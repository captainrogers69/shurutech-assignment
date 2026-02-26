import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final homeNotifier = ChangeNotifierProvider<_HomeNotifier>((ref) {
  return _HomeNotifier(/* ref */);
});

class _HomeNotifier extends ChangeNotifier {
  // final Ref _ref;
  _HomeNotifier(/* this._ref */);
}
