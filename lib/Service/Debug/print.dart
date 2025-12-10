import 'package:flutter/foundation.dart';

log(message) {
  if (kDebugMode) {
    print('\x1B[32m $message \x1B[0m');
  }
}

