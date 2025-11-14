import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:a/cancelled_exception.dart';

@NowaGenerated()
class CancellationToken {
  bool _isCancelled = false;

  bool get isCancelled {
    return _isCancelled;
  }

  void cancel() {
    _isCancelled = true;
  }

  void throwIfCancelled() {
    if (_isCancelled) {
      throw CancelledException();
    }
  }
}
