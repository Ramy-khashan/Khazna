import 'dart:async';

import '../constants/app_enum.dart';

class DataSync {
  final _controller = StreamController<DataKind>.broadcast();

  Stream<DataKind> get stream => _controller.stream;

  void notify(DataKind kind) => _controller.add(kind);
}
