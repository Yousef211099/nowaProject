import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:a/cancellation_token.dart';

@NowaGenerated()
class NetworkManager {
  NetworkManager._();

  bool _isConnected = true;

  final List<void Function()> _activeWorkflows = [];

  bool get isConnected {
    return _isConnected;
  }

  static final NetworkManager instance = NetworkManager._();

  /// Initialize connectivity monitoring
  Future<void> initialize() async {
    _isConnected = true;
  }

  /// Create a cancellation token for a workflow
  CancellationToken createWorkflowToken() {
    final token = CancellationToken();
    _activeWorkflows.add(() => token.cancel());
    return token;
  }

  /// Abort all active workflows silently
  void abortAllWorkflows() {
    for (final cancel in _activeWorkflows) {
      try {
        cancel();
      } catch (e) {}
    }
    _activeWorkflows.clear();
  }

  /// Execute a network operation with timeout and cancellation support
  Future<T?> executeWithTimeout({
    required Future<T> Function() operation,
    Duration timeout = const Duration(seconds: 30),
    CancellationToken? token,
  }) async {
    if (!_isConnected) {
      return null;
    }
    try {
      if (token?.isCancelled ?? false) {
        return null;
      }
      final futureOp = operation();
      final result = await futureOp.timeout(timeout);
      if (token?.isCancelled ?? false) {
        return null;
      }
      return result;
    } on TimeoutException catch (error) {
      abortAllWorkflows();
      return null;
    } catch (e) {
      final errorStr = e.toString().toLowerCase();
      if (errorStr.contains('websocket') ||
          errorStr.contains('timeout') ||
          errorStr.contains('connection') ||
          errorStr.contains('network')) {
        abortAllWorkflows();
        return null;
      }
      rethrow;
    }
  }

  /// Update connection status
  void updateConnectionStatus(bool isConnected) {
    if (!isConnected && _isConnected) {
      abortAllWorkflows();
    }
    _isConnected = isConnected;
  }
}
