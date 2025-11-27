import 'dart:async';

import 'package:rickandmortycharacterslistsa/core/di.dart';

class ErrorBus {
  final _streamController = StreamController<Exception>.broadcast();

  StreamSubscription<Exception> listen(void Function(Exception) listener) =>
      _streamController.stream.listen(listener);

  void addException(Exception exception) => _streamController.add(exception);

  void close() => _streamController.close();
}

mixin ErrorsHandlerMixin {
  final _bus = DI.get<ErrorBus>();

  void showError(Exception error) {
    _bus.addException(error);
  }
}
